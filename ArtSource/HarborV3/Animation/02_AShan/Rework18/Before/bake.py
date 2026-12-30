import os,sys,math,json,shutil
from pathlib import Path
import numpy as np
import maya.standalone as st
st.initialize()
import maya.cmds as c,maya.mel as mel,maya.api.OpenMaya as om,maya.api.OpenMayaAnim as oma
c.loadPlugin('fbxmaya');c.evaluationManager(mode='off');c.undoInfo(state=False)
D=Path(__file__).resolve().parent;base=D.parents[2]/'Rigging'/D.parent.name
z=np.load(D/'keys.npz');names=z['names'].tolist();data=z['data'];joints=['J_'+k for k in names]
os.chdir(D)
def export(file):
 mel.eval('FBXResetExport; FBXExportInAscii -v false; FBXExportInputConnections -v true; FBXExportEmbeddedTextures -v false; FBXExportSmoothingGroups -v true; FBXExportTriangulate -v false; FBXExportCameras -v false; FBXExportLights -v false; FBXExportBakeComplexAnimation -v false; FBXExportConstraints -v false; FBXExportSkins -v true;')
 mel.eval('FBXExport -f "'+(D/file).as_posix()+'" -s;')
def path(n):return om.MSelectionList().add(n).getDagPath(0)
def shape(k):return path(c.listRelatives('C02_'+k,s=True,ni=True,f=True)[0])
def make():
 c.file(str(D/'Rig.ma'),o=True,f=True,prompt=False,executeScriptNodes=False)
 c.currentUnit(time='ntscf');weights=json.load(open(D/'weights.json'))
 c.delete(c.ls(type='constraint') or []);c.delete('ANIMATION','C02_Landmarks')
 for j in joints:
  for ch in ('tx','ty','tz','rx','ry','rz'):
   for plug in c.listConnections(j+'.'+ch,s=1,d=0,p=True) or []:c.disconnectAttr(plug,j+'.'+ch)
  c.setAttr(j+'.r',0,0,0)
  if 'flex_' in j:c.setAttr(j+'.t',0,0,0)
 c.delete(c.ls('C02_Axial_*','C02_Hinge_*') or [])
 plan=json.load(open(D/'skeleton.json'))
 for key,(parent,p) in plan.items():
  j='J_'+key
  c.setAttr(j+'.rotate',0,0,0)
  c.setAttr(j+'.translate',*(np.array(p)-(np.array(plan[parent][1])if parent else np.zeros(3))))
 c.dgdirty(allPlugs=True);c.currentTime(0)
 for j in joints:
  assert max(abs(v)for v in c.xform(j,q=True,ro=True,ws=True))<.00001,j
 c.showHidden('J_root')
 for k in weights:c.parent('C02_'+k,w=True)
 c.select(['J_root']+['C02_'+k for k in sorted(weights)],r=True);export('Skin.fbx')
 c.playbackOptions(min=0,max=len(data)-1,ast=0,aet=len(data)-1)
 times=om.MTimeArray([om.MTime(x,om.MTime.uiUnit()) for x in range(len(data))])
 for j,vals in zip(joints,data.transpose(1,2,0)):
  for ch,seq in zip(('tx','ty','tz','rx','ry','rz'),vals):
   if np.ptp(seq)<1e-6:c.setAttr(j+'.'+ch,float(seq[0]));continue
   plug=om.MSelectionList().add(j+'.'+ch).getPlug(0)
   fn=oma.MFnAnimCurve();fn.create(plug,fn.kAnimCurveTA if ch[0]=='r' else fn.kAnimCurveTL)
   fn.addKeys(times,om.MDoubleArray((np.radians(seq) if ch[0]=='r' else seq).tolist()),fn.kTangentLinear,fn.kTangentLinear)
 # Add Y support keys strictly between samples. Never change the 60 Hz contacts or horizontal travel.
 import csv
 clips={r['id']:r for r in json.load(open('clips.json',encoding='utf8'))['rows']}
 extra=0
 for row in csv.DictReader(open('Support14.csv',encoding='utf-8-sig')):
  t=clips[row['id']]['start']+float(row['time'])-1
  value=np.interp(t,np.arange(len(data)),data[:,0,1])+float(row['lift'])
  c.setKeyframe(joints[0]+'.ty',t=t,v=float(value),itt='linear',ott='linear')
  extra+=1
 print('Y support',extra,flush=True)
 c.currentTime(1);c.select('J_root')
 c.file(rename=str(D/'Motion.ma'));c.file(save=True,type='mayaAscii',force=True)
 export('Motion.fbx')
 print('baked',len(data),len(joints),flush=True)
def check():
 target=z['pos'];frames=json.load(open('clips.json',encoding='utf8'))['rows']
 result={}
 for file in ['Motion.ma','Motion.fbx']:
  c.file(new=True,f=True);c.currentUnit(t='ntscf')
  if file.endswith('ma'):c.file(str(D/file),o=True,f=True,executeScriptNodes=False)
  else:c.file(str(D/file),i=True,type='FBX',prompt=False,ignoreVersion=True)
  print(file,c.currentUnit(q=True,t=True),len(c.ls(type='joint')),flush=True)
  paths=[path(j) for j in joints];err=[]
  for t in range(len(data)):
   c.currentTime(t)
   arr=np.array([list(p.inclusiveMatrix())[12:15] for p in paths])
   err.append(float(np.linalg.norm(arr-target[t],axis=1).max()))
  result[file]={r['id']:max(err[r['start']:r['start']+r['total']+1]) for r in frames}
  print(file,max(err),np.argmax(err),flush=True)
  json.dump(result,open('readback.json','w'),indent=1)
if sys.argv[1]=='make':make()
else:check()
st.uninitialize()
