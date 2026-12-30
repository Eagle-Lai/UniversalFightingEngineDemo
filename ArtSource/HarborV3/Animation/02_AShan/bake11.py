import os,sys,math,json,shutil
from pathlib import Path
import numpy as np
import maya.standalone as st
st.initialize()
import maya.cmds as c,maya.mel as mel,maya.api.OpenMaya as om,maya.api.OpenMayaAnim as oma
c.loadPlugin('fbxmaya');c.evaluationManager(mode='off');c.undoInfo(state=False)
D=Path(__file__).resolve().parent;base=D.parents[1]/'Rigging'/D.name
z=np.load(D/'keys.npz');names=z['names'].tolist();data=z['data'];joints=['J_'+k for k in names]
os.chdir(D)
def export(file):
 mel.eval('FBXResetExport; FBXExportInAscii -v false; FBXExportInputConnections -v true; FBXExportEmbeddedTextures -v false; FBXExportSmoothingGroups -v true; FBXExportTriangulate -v false; FBXExportCameras -v false; FBXExportLights -v false; FBXExportBakeComplexAnimation -v false; FBXExportConstraints -v false; FBXExportSkins -v true;')
 mel.eval('FBXExport -f "'+(D/file).as_posix()+'" -s;')
def path(n):return om.MSelectionList().add(n).getDagPath(0)
def shape(k):return path(c.listRelatives('C02_'+k,s=True,ni=True,f=True)[0])
def make():
 for f in base.glob('02*.png'):shutil.copyfile(f,D/f.name)
 # Preserve topology and UVs, replace the neutral arm, hand, finger and trouser surfaces.
 sculpt=np.load(D/'sculpt.npy')
 bounds=np.load(base/'02_AShan_mesh.npz')['bounds']
 names0=np.load(base/'poses.npz')['names'].tolist()
 def apply_form(k,obj):
  i=names0.index(k);pts=sculpt[bounds[i]:bounds[i+1]]
  fn=om.MFnMesh(obj)
  if len(pts)!=fn.numVertices:raise ValueError(k)
  fn.setPoints(om.MPointArray([om.MPoint(*p) for p in pts]),om.MSpace.kObject)
  fn.updateSurface()
 edited=[p+'_'+s for p in ('arm','glove','index','middle','ringFinger','little','thumb','trousers') for s in ('L','R')]
 c.file(str(base.parents[1]/'Characters'/D.name/(D.name+'.ma')),o=True,f=True,prompt=False,executeScriptNodes=False)
 for k in edited:apply_form(k,shape(k))
 c.file(rename=str(D/'02_AShan.ma'));c.file(save=True,type='mayaAscii',force=True)
 c.file(str(base/'Rig.ma'),o=True,f=True,prompt=False,executeScriptNodes=False)
 c.currentUnit(time='ntscf');c.currentTime(0)
 weights=json.load(open(D/'weights.json'))
 for k,(js,w) in weights.items():
  sk=next(x for x in c.listHistory('C02_'+k) if c.nodeType(x)=='skinCluster')
  fn=oma.MFnSkinCluster(om.MSelectionList().add(sk).getDependNode(0))
  if k in edited:
   obj=fn.inputShapeAtIndex(0)
   apply_form(k,obj)
  co=om.MFnSingleIndexedComponent();ob=co.create(om.MFn.kMeshVertComponent);co.setCompleteData(len(w))
  assert js==[i.partialPathName()[2:] for i in fn.influenceObjects()]
  fn.setWeights(shape(k),ob,om.MIntArray(range(len(js))),om.MDoubleArray(np.array(w).ravel().tolist()),False)
 for n in c.ls(type='file'):
  s=c.getAttr(n+'.fileTextureName');c.setAttr(n+'.fileTextureName',Path(s).name,type='string')
 c.dgdirty(allPlugs=True)
 for k in edited:
  i=names0.index(k);ref=sculpt[bounds[i]:bounds[i+1]]
  pts=np.array(om.MFnMesh(shape(k)).getPoints(om.MSpace.kWorld))[:,:3]
  diff=np.abs(ref-pts).max()
  print(k,'neutral',diff,flush=True)
  assert diff<.01
 c.file(rename=str(D/'Rig.ma'));c.file(save=True,type='mayaAscii',force=True)
 c.delete(c.ls(type='constraint') or []);c.delete('ANIMATION','C02_Landmarks')
 for j in joints:
  for ch in ('tx','ty','tz','rx','ry','rz'):
   for plug in c.listConnections(j+'.'+ch,s=1,d=0,p=True) or []:c.disconnectAttr(plug,j+'.'+ch)
  c.setAttr(j+'.r',0,0,0)
  if 'flex_' in j:c.setAttr(j+'.t',0,0,0)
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



