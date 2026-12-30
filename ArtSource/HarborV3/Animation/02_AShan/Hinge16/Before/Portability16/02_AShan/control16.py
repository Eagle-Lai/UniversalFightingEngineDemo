from pathlib import Path
import math,json
import maya.standalone as st
st.initialize()
import maya.cmds as c
D=Path(__file__).resolve().parent
c.file(str(D/'Rig.ma'),o=True,f=True,executeScriptNodes=False,prompt=False)
c.evaluationManager(mode='off')
out=[]
for s in ['_L','_R']:
 for a in [0,45,75,90,105,120,132]:
  c.setAttr('CTL_elbow'+s+'.rx',-a)
  def rot(k):
   r=c.getAttr('J_'+k+s+'.rotate')[0]
   return abs(r[0])
  def ang(k):
   import maya.api.OpenMaya as om
   r=c.getAttr('J_'+k+s+'.rotate')[0]
   q=om.MEulerRotation(*[math.radians(t)for t in r]).asQuaternion()
   return math.degrees(2*math.acos(min(1,abs(q.w))))
  bend=ang('elbow')
  t=min(1,max(0,(math.cos(math.radians(39))-math.cos(math.radians(bend*.5)))/(math.cos(math.radians(39))-math.cos(math.radians(63)))))
  f=(.097+(.342-.097)*t*t*(3-2*t))/2
  out.append([s,a,bend,ang('upperFold'),ang('lowerFold'),abs(ang('lowerFold')-bend*f),abs(ang('upperFold')-bend*(1-f))])
  print(out[-1],flush=True)
 c.setAttr('CTL_elbow'+s+'.rx',0)
(D/'Controls.json').write_text(json.dumps(out,indent=1))
assert max(max(i[-2:])for i in out)<.01 and max(i[2]for i in out)>130
st.uninitialize()
