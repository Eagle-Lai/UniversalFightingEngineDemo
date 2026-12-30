import os,sys,hashlib,shutil,json
from pathlib import Path
import numpy as np
import maya.standalone as st
st.initialize(name='python')
import maya.cmds as c,maya.mel as mel,maya.api.OpenMaya as om
H=Path(__file__).resolve().parent;C=H.parent
sys.path.insert(0,str(H))
import shape
c.loadPlugin('fbxmaya')
def open_file(f):
 c.file(new=True,force=True)
 if f.suffix=='.ma':c.file(f.as_posix(),o=True,f=True,prompt=False,executeScriptNodes=False)
 else:c.file(f.as_posix(),i=True,type='FBX',ignoreVersion=True,mergeNamespacesOnClash=False,namespace=':')
def geo(k):
 node=c.listRelatives('C02_'+k,shapes=True,noIntermediate=True,fullPath=True)[0]
 return om.MFnMesh(om.MSelectionList().add(node).getDagPath(0))
def pts():
 return np.concatenate([np.array(geo(k).getPoints(om.MSpace.kWorld))[:,:3] for k in shape.parts])
def digest(f):return hashlib.sha256(f.read_bytes()).hexdigest()
def check_scene():
 res=dict(meshes=len(c.ls(type='mesh',ni=True)),vertices=0,quads=0,tris=0,uv=0,normalErrors=0,invalidTangent=0,locators=len(c.ls(type='locator')),joints=len(c.ls(type='joint')),skin=len(c.ls(type='skinCluster')),curves=len(c.ls(type='animCurve')),textures=[c.getAttr(x+'.fileTextureName')for x in c.ls(type='file')])
 for k in shape.parts:
  m=geo(k);res['vertices']+=m.numVertices;res['quads']+=int(sum(np.array(m.getVertices()[0])==4));res['tris']+=len(m.getTriangles()[1])//3;res['uv']+=m.numUVs()
  n=np.array(m.getNormals());t=np.array(m.getTangents())
  res['normalErrors']+=int((~np.isfinite(n).all(1)|(np.linalg.norm(n,axis=1)<.9)).sum())
  res['invalidTangent']+=int((~np.isfinite(t).all(1)).sum())
 assert res['skin']==res['curves']==res['joints']==0
 return res
expected=['180367af0a842b7470d86bdb4142aec9b51cb3b6416b78cd12693456f77444df','76ac12de40712ebe125961f8a6e5148e0269be3b789c6a59bb721f45ba0f27ab']
prior=H/'Before';prior.mkdir(exist_ok=True)
for name,sha in zip(['02_AShan.ma','02_AShan.fbx'],expected):
 if not (prior/name).is_file():
  assert digest(C/name)==sha
  shutil.copyfile(C/name,prior/name)
 assert digest(prior/name)==sha
if not (prior/'validation.json').exists():shutil.copyfile(C/'validation.json',prior/'validation.json')
os.chdir(C);c.workspace(str(C),openWorkspace=True)
def cleanpaths(p):
 raw=p.read_bytes()
 for root in [H,C]:
  for x in [root.as_posix()+'/',str(root)+chr(92),str(root).replace(chr(92),chr(92)*2)+chr(92)*2]:raw=raw.replace(x.encode(),b'')
 if p.suffix=='.fbx':
  import re
  raw=re.sub(rb'(Original\|ApplicationActiveProject[^\n]*, )"[^"]*"',rb'\1"."',raw)
  raw=raw.replace(b'..'+chr(92).encode()+b'02_AShan_',b'02_AShan_').replace(b'../02_AShan_',b'02_AShan_')
  raw=raw.replace(str(H).encode(),b".").replace(H.as_posix().encode(),b".")
  raw=raw.replace(str(C).encode(),b".").replace(C.as_posix().encode(),b".")
 if p.suffix=='.ma':assert b'UniversalFightingEngineDemo/' not in raw
 p.write_bytes(raw)
if 'read' not in sys.argv:
 q=np.load(H/'design.npy');open_file(prior/'02_AShan.ma')
 assert abs(pts()-shape.orig).max()<.0001
 changed=[]
 for k in shape.parts:
  sl=shape.part(k)
  if np.max(abs(q[sl]-shape.orig[sl]))<1.e-6:continue
  changed.append(k);g=geo(k);g.setPoints(om.MPointArray([om.MPoint(*p) for p in q[sl]]),om.MSpace.kWorld);g.updateSurface()
 assert len(changed)==24
 landmarks={}
 for s in [-1,1]:
  tag=shape.sideKey(s);O,U,X,Z=shape.basis(s)
  loc={'shoulder':O+U*6.7,'elbow':O+U*35.8,'wrist':O+U*62.7,'hand':O+U*70.0,'finger':q[shape.part('middle'+tag)][129]}
  w,old=shape.frame(s);r=np.deg2rad(12);new=np.array([X*np.cos(r)-Z*np.sin(r),U,Z*np.cos(r)+X*np.sin(r)])
  for key in ['lamp','beam']:
   before=np.array(c.xform('C02_LOC_'+key+tag,q=True,ws=True,t=True))
   loc[key]=loc['wrist']+((before-w)@old.T+[0,.34,.15])@new
  for key,newpos in loc.items():
   c.xform('C02_LOC_'+key+tag,ws=True,t=newpos.tolist())
   landmarks[key+tag]=newpos.tolist()
 (H/'landmarks.json').write_text(json.dumps(landmarks,indent=2))
 for f in c.ls(type='file'):
  name=f+'.fileTextureName';c.setAttr(name,Path(c.getAttr(name)).name,type='string')
 c.select(clear=True)
 c.file(rename=(H/'02_AShan.ma').as_posix());c.file(save=True,type='mayaAscii',force=True)
 cleanpaths(H/'02_AShan.ma')
 c.select(['C02_'+k for k in shape.parts],r=True)
 mel.eval('FBXResetExport; FBXExportInAscii -v true; FBXExportInputConnections -v true; FBXExportEmbeddedTextures -v false; FBXExportSmoothingGroups -v true; FBXExportTriangulate -v false; FBXExportCameras -v false; FBXExportLights -v false; FBXExportBakeComplexAnimation -v false; FBXExportSkins -v false;')
 mel.eval('FBXExport -f "'+(H/'02_AShan.fbx').as_posix()+'" -s;')
 cleanpaths(H/'02_AShan.fbx')
 print('built',changed)
else:
 results={}
 q=np.load(H/'design.npy')
 for kind in ['ma','fbx']:
  f=H/('02_AShan.'+kind);open_file(f);res=check_scene()
  V=pts();err=np.linalg.norm(V-q,axis=1).max();res['maxErrorCm']=float(err);res['sha256']=digest(f)
  np.save(H/('Read'+kind),V);results[kind.upper()]=res;print(kind,res,flush=True)
  assert err<.0002 and res['vertices']==34808 and res['normalErrors']==res['invalidTangent']==0
 (H/'validation.json').write_text(json.dumps(results,indent=2))
st.uninitialize()

