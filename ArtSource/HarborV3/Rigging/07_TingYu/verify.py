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
pre='C%02d_'%N; D=W/key;src=S/(key+'.ma')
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
def place(m,p):c.xform(m,t=list(p),ws=True)
def group(n,p,parent=None):
 g=c.group(em=True,n=n,**({'p':parent} if parent else {}));place(g,p);return g
def attach(source,target,orient=False):
 con=(c.orientConstraint if orient else c.parentConstraint)(source,target,mo=False)[0];return con
def follow(name):
 g=group('Space_'+name,P[name],rig);attach('J_'+name,g);return g
def ctrl(n,p,parent,r=4,normal=(0,0,1),move=False):
 z=group('Zero_'+n,p,parent);a=c.circle(n='CTL_'+n,r=r,nr=normal,ch=False,s=12)[0];c.parent(a,z,r=True)
 c.setAttr(a+'.overrideEnabled',1);c.setAttr(a+'.overrideColor',18 if n.endswith('_L') else 20 if n.endswith('_R') else 17)
 for ch in ['sx','sy','sz','v']+([] if move else ['tx','ty','tz']):c.setAttr(a+'.'+ch,l=True,k=False)
 C[n]=a;return a
def bone(n,p,b=None,driver=None,r=4,normal=(0,0,1),move=False,manual=True):
 p=A(p,dtype=float);P[n]=p;par[n]=b
 j=c.createNode('joint',n='J_'+n,**({'p':'J_'+b} if b else {}));place(j,p);c.setAttr(j+'.radius',min(1.4,r*.28));c.setAttr(j+'.segmentScaleCompensate',0)
 if manual:
  a=ctrl(n,p,driver or C[b],r,normal,move);attach(a,j);return a
 return j
def channel(a,k,v=0,low=0,high=1):
 c.addAttr(a,ln=k,at='double',min=low,max=high,dv=v,k=True);return a+'.'+k
def multiply(source,k,target):
 u=c.createNode('multDoubleLinear');c.connectAttr(source,u+'.input1');c.setAttr(u+'.input2',float(k));c.connectAttr(u+'.output',target)
def mix(q,names,breaks):
 v=np.clip(np.interp(q,breaks,np.arange(len(names))),0,len(names)-1)
 return dict(zip(names,np.maximum(0,1-abs(v[None]-np.arange(len(names))[:,None]))))
def bind(n,w):
 if isinstance(w,str):w={w:np.ones(len(V[n]))}
 labels=list(w);arr=np.stack(list(w.values()),1).astype(float)
 arr[arr<.0011]=0;arr/=arr.sum(1,keepdims=True)
 assert np.all(np.isfinite(arr)) and (arr>=0).all() and (arr>0).sum(1).max()<=4,n
 sk=c.skinCluster(['J_'+x for x in labels],pre+n,tsb=True,mi=4,omi=False,nw=1,sm=0,n='Skin_'+n)[0]
 f,sh,ob,order=skinfo(n)
 arr=arr[:,[labels.index(i) for i in order]]
 f.setWeights(sh,ob,om.MIntArray(range(len(order))),om.MDoubleArray(arr.ravel().tolist()),False)
 weights[n]=[order,arr.tolist()]
def limb(side,arm):
 a,b,e=[i+side for i in (['shoulder','elbow','wrist'] if arm else ['hip','knee','ankle'])]
 base='clavicle'+side if arm else 'pelvis';k=('Arm' if arm else 'Leg')+side
 upper,mid,end=[P[i] for i in (a,b,e)]
 d=unit(end-upper);pole=mid+unit(mid-upper-d*np.dot(d,mid-upper))*38
 ik=ctrl('IK_'+k,end,C['root'],8,(0,1,0),True)
 pv=ctrl('PV_'+k,pole,C['root'],4,(0,0,1),True)
 sw=channel(ik,'IK',1)
 target=ik
 if not arm:
  heel=group('Heel'+side,[end[0],0,-7],ik)
  ball=group('Ball'+side,[end[0],0,P['toe'+side][2]*.65],heel)
  target=group('Sole'+side,end,ball)
  multiply(channel(ik,'Heel',0,-60,0),1,heel+'.rx');multiply(channel(ik,'Roll',0,0,65),1,ball+'.rx')
 chain=[];prev=C[base]
 for n in [a,b,e]:
  j=c.createNode('joint',n='Solver_'+n,p=prev);place(j,P[n]);chain.append(j);prev=j
 c.hide(chain[0])
 h=c.ikHandle(sj=chain[0],ee=chain[-1],sol='ikRPsolver',n='RP_'+k)[0]
 c.parent(h,target);c.hide(h);c.poleVectorConstraint(pv,h)
 rev=c.createNode('reverse');c.connectAttr(sw,rev+'.inputX')
 for i,n in enumerate([a,b,e]):
  z=base if not i else [a,b][i-1]
  j=bone(n,P[n],z,manual=False)
  fk=ctrl(n,P[n],C[z],6,(1,0,0))
  con=c.orientConstraint(fk,chain[i] if i<2 else target,j,mo=False)[0]
  c.setAttr(con+'.interpType',2)
  for u,label in zip([rev+'.outputX',sw],c.orientConstraint(con,q=True,wal=True)):c.connectAttr(u,con+'.'+label)
 C[e]=follow(e)
 if arm:
  twist=bone('twist'+side,mid+.62*(end-mid),b,manual=False)
  con=c.orientConstraint('J_'+b,'J_'+e,twist)[0];c.setAttr(con+'.interpType',2)
  bone('palm'+side,P['hand'+side],e,r=3)
  bone('grip'+side,P['hand'+side],'palm'+side,r=2,move=True)
 else:
  bone('toe'+side,end+[0,-end[1]*.65,P['toe'+side][2]*.63],e,r=5,normal=(1,0,0))
def digits(side):
 for f in ('index','middle','ringFinger','little','thumb'):
  m=f+side;v=V[m];line=v[:128].reshape(16,8,3).mean(1)
  q=norm(v[:,None]-line,axis=2).argmin(1).astype(float);q[:128]=np.repeat(np.arange(16),8);q[128:130]=[0,15]
  names=['palm'+side];ax=np.cross(line[5]-line[0],line[12]-line[5])
  if norm(ax)<.02:ax=[1,0,0]
  for i,idx in enumerate([1,5,10]):
   n=f+str(i+1)+side;bone(n,line[idx],names[-1],r=1.45,normal=unit(ax));names.append(n)
   curl[n]=unit(ax)
  Wt[m]=mix(q,names,[0,2.8,7.5,12.5])
def body():
 global rig
 rig=group('ANIMATION',[0,0,0]);bone('root',P['root'],driver=rig,r=43,normal=(0,1,0),move=True)
 cog=ctrl('COG',P['pelvis'],C['root'],35,(0,1,0),True)
 for b,n,r in zip(['root','pelvis','spine','chest','neck'],['pelvis','spine','chest','neck','head'],[29,26,32,13,19]):
  bone(n,P[n],b,cog if n=='pelvis' else None,r,(0,1,0),n=='pelvis')
 for s,g in [('_L',1),('_R',-1)]:
  bone('clavicle'+s,P['neck']*.68+P['shoulder'+s]*.32,'chest',r=6)
  limb(s,True);limb(s,False);digits(s)
  bone('eye'+s,P.get('eye'+s,P['head']+[3.4*g,7.3,11]),'head',r=2)
 bone('jaw',P['head']+[0,4,7],'head',r=5,normal=(1,0,0))
def basic(n,v):
 x,y,z=v.T;s=n[-2:];b=n[:-2];H=P['pelvis'][1]
 if b in ('arm','armhole','bracer','upper_arm','forearm','elbow_joint','arm_trim','sleeve_edge','shoulder_band','rescue_patch','wrist_wrap','cable_braid','cable_cuff'):
  a,m,e=[P[i+s] for i in ['shoulder','elbow','wrist']]
  if b in ('wrist_wrap','cable_braid','cable_cuff','bracer'):return 'twist'+s
  if b in ('rescue_patch','shoulder_band','sleeve_edge','arm_trim','armhole'):return 'shoulder'+s
  q=(v-m)@unit(e-a);l=norm(m-a);h=norm(e-m)
  return mix(q,['shoulder'+s,'elbow'+s,'twist'+s,'wrist'+s],[-10,10,h*.8,h+3])
 if b=='glove':return 'palm'+s
 if b in ['trousers','gaiter','gather','knee_guard','pocket','thigh_webbing','boot','long_coat','tunic_tail','side_flap']:
  if b=='boot':return mix(z,['ankle'+s,'toe'+s],[P['toe'+s][2]*.48,P['toe'+s][2]*.81])
  if b in ('pocket','thigh_webbing'):return 'hip'+s
  if b=='knee_guard':return 'knee'+s
  k=P['knee'+s][1];a=P['ankle'+s][1]
  yy=np.interp(y,[a+1,a+13,k-11,k+11,H-14,H+4],[0,1,1,2,2,3])
  return mix(yy,['ankle'+s,'knee'+s,'hip'+s,'pelvis'],range(4))
 if n=='neck':return mix(y,['chest','neck','head'],[P['neck'][1]-6,P['neck'][1]+2,P['head'][1]+2])
 if n=='walrus_eyes':return {'eye_L':x>0,'eye_R':x<=0}
 if b=='orbital':return 'eye'+s
 if n in ('face','walrus_skin','octopus_mantle'):
  jaw=np.clip((P['head'][1]+4-y)/5,0,1)*np.clip((z-6)/6,0,1)
  out={'jaw':jaw,'head':1-jaw}
  if n=='face':
   for t in ['_L','_R']:
    eye=np.maximum(0,1-norm((v-P['eye'+t])/[2.8,1.65,3.3],axis=1))*.7
    out['eye'+t]=eye;out['head']-=eye
  return out
 if re.match('sailor|soft_cap|hair|visor|feather|headband|goggle|snout|tusk|whisker',n):return 'head'
 if re.match('belt|buckle|pants_seat|waist_tool|sash|compass|hook|cooler|lamp|tunic_front|chart_tab',n):return 'pelvis'
 if re.match('winch|anchor|wing|roll_case|collar|stand_collar|chest_|ratchet|rescue_lock',n):return 'chest'
 return mix(y,['pelvis','spine','chest'],[H+6,P['spine'][1],P['chest'][1]-2])


import time
orig=np.load(W/(key+'.npz'));names=orig['names'].tolist();js=orig['joints'].tolist()
ref=orig['points'];ws=json.loads((D/'weights.json').read_text());out={}
temp=W/('read_'+key);temp.mkdir(exist_ok=True)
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
  if t in (1,11,21,31,51,61,91,101,121):
   q.append([c.xform(j,q=True,ws=True,m=True) for j in js])
  if t==1:data['height']=float(np.ptp(p[:,1]))
 if file=='Rig.ma' or file=='Motion.ma':transforms=A(q)
 data['jointMatrixDelta']=float(abs(A(q)-transforms).max());data['frames']=len(frames);data['maxPointDelta']=max(delta);data['worstFrame']=int(np.argmax(delta)+1)
 print(str(data)[-430:],flush=True);dump()
st.uninitialize()


