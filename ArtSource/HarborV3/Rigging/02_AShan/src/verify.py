"""Harbor V3. Maya 2025 mayapy, numpy. Run from project root, separate MAYA_APP_DIR for each process."""
import os,sys,math,json,re,shutil,hashlib,csv
from pathlib import Path
import numpy as np
import maya.standalone as st
st.initialize(name='python')
import maya.cmds as c,maya.mel as mel,maya.api.OpenMaya as om,maya.api.OpenMayaAnim as oma
c.loadPlugin('fbxmaya')
c.evaluationManager(mode='off');c.undoInfo(state=False)
N=int(sys.argv[1]); W=Path(sys.argv[2]).resolve()
S=next(Path('ArtSource/HarborV3/Characters').resolve().glob('%02d_*'%N));key=S.name
pre='C%02d_'%N; D=W;src=S/(key+'.ma')
A=np.asarray; norm=np.linalg.norm
def unit(v):return v/norm(v)
def rot(axis,deg):return np.degrees(list(om.MQuaternion(math.radians(deg),om.MVector(*unit(axis))).asEulerRotation())[:3])
def path(m):return om.MSelectionList().add(m).getDagPath(0)
def shape(n):return c.listRelatives(pre+n,s=True,ni=True,f=True)[0]
def fn(n):return om.MFnMesh(path(shape(n)))
def pts(n):return np.array(fn(n).getPoints(om.MSpace.kWorld))[:,:3]
def pos(n):return A(c.xform(n,q=1,t=1,ws=1))
def skinfo(n):
 sk=next(x for x in c.listHistory(pre+n) if c.nodeType(x)=='skinCluster')
 f=oma.MFnSkinCluster(om.MSelectionList().add(sk).getDependNode(0))
 co=om.MFnSingleIndexedComponent();ob=co.create(om.MFn.kMeshVertComponent);co.setCompleteData(fn(n).numVertices)
 return f,path(shape(n)),ob,[i.partialPathName()[2:] for i in f.influenceObjects()]
def points(names):return np.concatenate([pts(n) for n in names])
def meshes():return sorted(i.split('|')[-2][4:] for i in c.ls(type='mesh',ni=True,l=True))
def load(file):
 c.file(new=True,f=True)
 if file.suffix=='.ma':c.file(str(file),o=True,f=True,prompt=False,executeScriptNodes=False)
 else:c.currentUnit(time='ntsc');c.file(str(file),i=True,type='FBX',prompt=False,ignoreVersion=True)
 c.currentTime(1)
import time
orig=np.load(D/'poses.npz');names=orig['names'].tolist();js=orig['joints'].tolist()
ref=orig['points'];ws=json.loads((D/'weights.json').read_text());out={}
temp=Path('Temp/AShan2025/relocate').resolve();temp.mkdir(exist_ok=True)
for f in D.iterdir():
 if f.suffix in ['.ma','.fbx','.png']:shutil.copyfile(f,temp/f.name)
os.chdir(temp);c.workspace(dir=str(temp))
def dump(): (D/'readback.json').write_text(json.dumps(out,indent=2,ensure_ascii=False))
for file in ['Rig.ma','Skin.fbx','Motion.ma','Baked.fbx']:
 load(temp/file);print(file,flush=True)
 data=out[file]=dict(unit=c.currentUnit(q=True,l=True),up=c.upAxis(q=True,axis=True),timeUnit=c.currentUnit(q=True,time=True),meshes=len(meshes()),skin=len(c.ls(type='skinCluster')),bones=len(c.ls('J_*',type='joint')),keys=len(c.ls(type='animCurve')),cycles=c.cycleCheck(all=True,list=True) or [],texture=[c.getAttr(i+'.fileTextureName') for i in c.ls(type='file')],absolutePaths=len(re.findall(rb'[A-Za-z]:[\\/]',(temp/file).read_bytes())))
 data['relocated']=bool(data['texture']) and all(Path(i).resolve().is_file() and Path(i).resolve().parent==temp for i in data['texture'])
 data['texture']=[Path(i).name for i in data['texture']]
 print(str(data)[:520],flush=True);dump()
 assert meshes()==names and all(c.objExists(j) for j in js)
 wmax=err=sumerr=bad=cross=total=0;counts={};tris=[];cols=[];offset=0;bounds=[0]
 for n in names:
  f,sh,ob,order=skinfo(n);arr,k=f.getWeights(sh,ob);w=A(arr).reshape(-1,k)
  labs,truth=ws[n];truth=A(truth);total+=len(w);counts[n]=len(w)
  wmax=max(wmax,int((w>1e-7).sum(1).max()));sumerr=max(sumerr,float(abs(w.sum(1)-1).max()));bad+=int((~np.isfinite(w)|(w<0)).sum())
  for a in set(order+labs):
   val=w[:,order.index(a)] if a in order else np.zeros(len(w))
   err=max(err,float(abs(val-(truth[:,labs.index(a)] if a in labs else 0)).max()))
   if (n.endswith('_L') and a.endswith('_R')) or (n.endswith('_R') and a.endswith('_L')):cross+=int((val>1e-6).sum())
  if file=='Rig.ma':
   m=fn(n);fc,fi=m.getVertices();tc,ti=m.getTriangles();u,v=m.getUVs();uc,ui=m.getAssignedUVs()
   ix=np.repeat(np.arange(len(fc)),fc)*1000000+fi;to=np.argsort(ix)
   ids=to[np.searchsorted(ix[to],np.repeat(np.arange(len(tc)),A(tc)*3)*1000000+ti)]
   cols.append(np.stack([u,v],1)[A(ui)[ids]]);tris.append(A(ti).reshape(-1,3)+offset);offset+=len(w);bounds.append(offset)
 data.update(vertices=total,maxInfluences=wmax,sumError=sumerr,invalid=bad,crossSide=cross,weightDelta=err)
 if file=='Rig.ma':
  np.savez(W/(key+'_mesh.npz'),tri=np.vstack(tris),uv=np.vstack(cols),bounds=bounds)
  c.select([pre+n for n in names]);data['defects']={k:len(c.polyInfo(**{k:True}) or []) for k in ['nonManifoldEdges','nonManifoldVertices','laminaFaces','invalidEdges','invalidVertices']};data['triangles']=int(sum(len(x) for x in tris));data['uvRange']=[float(np.vstack(cols).min()),float(np.vstack(cols).max())]
  before=points(names)
  c.setAttr('CTL_root.t',7,3,-5);data['rootDelta']=float(abs(points(names)-before-[7,3,-5]).max());c.setAttr('CTL_root.t',0,0,0)
  for k in ('Arm_L','Arm_R','Leg_L','Leg_R'):c.setAttr('CTL_IK_'+k+'.IK',0)
  data['switchAtBind']=float(abs(points(names)-before).max())
  c.setAttr('CTL_elbow_L.rx',-38);data['fkDisplacement']=float(norm(points(names)-before,axis=1).max());c.setAttr('CTL_elbow_L.rx',0)
  for k in ('Arm_L','Arm_R','Leg_L','Leg_R'):c.setAttr('CTL_IK_'+k+'.IK',1)
  data['restore']=float(abs(points(names)-before).max())
 frames=range(1,122) if file in ('Motion.ma','Baked.fbx') else [1]
 delta=[];q=[];angles=[]
 for t in frames:
  c.currentTime(t);p=points(names)
  delta.append(float(norm(p-ref[t-1],axis=1).max()))
  if t in (28,30):data[str(t)]=[pos('J_lamp_R').tolist(),pos('J_beam_R').tolist()]
  if t in (1,11,21,31,51,61,91,101,121):
   q.append([c.xform(j,q=True,ws=True,m=True) for j in js])
  if t==1:data['height']=float(np.ptp(p[:,1]))
 if file=='Rig.ma' or file=='Motion.ma':transforms=A(q)
 data['jointMatrixDelta']=float(abs(A(q)-transforms).max());data['frames']=len(frames);data['maxPointDelta']=max(delta);data['worstFrame']=int(np.argmax(delta)+1)
 print(str(data)[-430:],flush=True);dump()
st.uninitialize()



