from pathlib import Path
import maya.standalone as st
st.initialize()
import maya.cmds as c,json
c.loadPlugin('fbxmaya')
D=Path.cwd()
base=D.parents[4]/'Assets/New_Model/HarborV3/Animation'
for file in sorted(base.glob('*Reactions.fbx')):
 c.file(new=True,f=True);c.currentUnit(time='ntscf');c.file(str(file),i=True,type='FBX',prompt=False)
 print(file.name,len(c.ls(type='joint')),c.ls(type='joint')[:3],c.ls('*root*')[:5],c.currentUnit(q=True,time=True),flush=True)
 if '06_' in file.name:
  for t in [258,274,301]:
   c.currentTime(t);print(t,c.getAttr("J_root.t"),c.getAttr("J_root.r"),c.xform('J_pelvis',q=True,ws=True,t=True))
st.uninitialize()
