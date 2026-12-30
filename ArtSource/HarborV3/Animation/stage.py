"""mayapy stage.py <number> <empty output> [check]. Run in project root."""
import os,sys,json,math,time
from pathlib import Path
import maya.standalone as st
st.initialize(name='python')
import maya.cmds as c,maya.mel as mel,maya.api.OpenMaya as om,maya.api.OpenMayaAnim as anim
import numpy as np
D=Path(__file__).resolve().parent
pair=os.environ.get('HARBOR_PAIR')=='1'
N=int(sys.argv[1]);R=next((D.parent/'Rigging').glob('%02d_*'%N));O=Path(sys.argv[2]).resolve()
unit=R.name;book={r['id']:r for r in json.loads((D/'catalog.json').read_text(encoding='utf8')) if r['unit']==unit}
P={k:np.array(v[1]) for k,v in json.loads((R/'skeleton.json').read_bytes()).items()}
J=['J_'+k for k in P]
c.loadPlugin('fbxmaya');c.evaluationManager(mode='off')
def dag(n):return om.MSelectionList().add(n).getDagPath(0)
def mat(n):return np.array(dag(n).inclusiveMatrix()).reshape(4,4)
def read(f):
 c.file(new=True,f=True)
 c.currentUnit(t='ntscf')
 if f.suffix=='.ma':c.file(str(f),open=True,force=True,prompt=False,executeScriptNodes=False)
 else:c.file(str(f),i=True,type='FBX',ignoreVersion=True,prompt=False)
 c.currentUnit(t='ntscf',updateAnimation=False)
def sample(end):
 nodes=[dag(j) for j in J]
 trans=[om.MFnTransform(d) for d in nodes];local=[];world=[]
 for t in range(1,end+1):
  c.currentTime(t,edit=True,update=True)
  world.append([list(d.inclusiveMatrix())[12:15] for d in nodes])
  local.append([list(d.translation(om.MSpace.kTransform))[:3]+list(d.rotation())[:3] for d in trans])
 return np.array(local),np.array(world)
if len(sys.argv)>3:
 ref=np.load(O/'world.npy');out={}
 for f in [O/'Motion.ma',O/(unit+'.fbx')]:
  read(f);_,w=sample(len(ref));err=np.linalg.norm(w-ref,axis=2)
  for row in json.loads((O/'clips.json').read_bytes())['rows'][:-1]:
   at=row['start']+row['total'];err[at:at+2]=0 # padding is outside every take
  k=np.unravel_index(err.argmax(),err.shape)
  out[f.name]=dict(peakCM=float(err.max()),bone=J[k[1]],frame=int(k[0]+1),frames=len(ref),fps=c.currentUnit(q=1,time=1))
  print(out,flush=True)
 (O/'readback.json').write_text(json.dumps(out,indent=2))
 st.uninitialize();sys.exit()
O.mkdir(parents=True,exist_ok=False)
read(R/'Rig.ma')
if pair:rest=sample(1)[0][0]
for node in c.ls(type='file'):c.setAttr(node+'.fileTextureName',(Path('ArtSource/HarborV3/Rigging').resolve()/unit/(unit+'_BaseColor.png')).as_posix(),type='string')
def mesh(n):
 d=dag('C%02d_'%N+n);d.extendToShape()
 return np.array(om.MFnMesh(d).getPoints(om.MSpace.kWorld))[:,:3]
def unitvec(x):return x/np.linalg.norm(x)
def deg(q):return np.degrees(list(q)[:3])
zero={s:mat('Zero_PV_Arm'+s)[3,:3] for s in ('_L','_R')}
curl={}
for g,s in [(1,'_L'),(-1,'_R')]:
 for f in ['index','middle','ringFinger','little','thumb']:
  line=mesh(f+s)[:128].reshape(16,8,3).mean(1)
  axis=np.cross(line[5]-line[0],line[12]-line[5])
  for i,angle in enumerate([16,42,38]):
   curl[f+str(i+1)+s]=deg(om.MQuaternion(math.radians(11 if f=='thumb' else angle),om.MVector(*unitvec(axis))).asEulerRotation())
if N==6:bottom=P['anchor'][1]-mesh('anchor_flukes')[:,1].min()
index=[];keys={};offset=1
def begin(id,name='',total=0,at=[]):
 global active,offset
 active=dict(book[id]) if id in book else dict(unit=unit,id=id,name=name,total=total,key=unit+'_'+id,at=at,body=name,stance='*')
 active['start']=offset;index.append(active);offset+=active['total']+3
def write(t,n,v):keys.setdefault('CTL_'+n,{})[active['start']+t-1]=float(v)
def vec(t,n,v,k='r'):
 for a,x in zip('xyz',v):write(t,n+'.'+k+a,x)
def pos(t,n,v):vec(t,n,v,'t')
def pose(t,h,z,b,y,L,Rt,*,x=0,lean=0,cl=0,lf=(0,0,0,0),rf=(0,0,0,0),gear=0,force=0,glance=0,roll=0):
 # Hands in cm from shoulder line after compression. Feet in root space.
 pos(t,'COG',[x,-h,z]);vec(t,'pelvis',[b*.18,y*.28,lean*.24])
 vec(t,'spine',[b*.5,y*.36,lean*.42]);vec(t,'chest',[b*.32,y*.36,lean*.34])
 vec(t,'head',[-.58*b+glance,-.63*y,-.55*lean]);vec(t,'jaw',[6*force,0,0])
 for g,s,w,foot in [(1,'_L',L,lf),(-1,'_R',Rt,rf)]:
  a='IK_Arm'+s;wx,wy,wz=w[:3];target=np.array([wx,P['shoulder'+s][1]-h+wy,wz])
  pos(t,a,target-P['wrist'+s]);vec(t,'clavicle'+s,[0,-g*(wz-40)*.17,g*(force*3+max(0,wy)*.22)])
  pos(t,'PV_Arm'+s,np.array([g*(P['shoulder_L'][0]+29+8*force),P['elbow'+s][1]-h-21+wy*.42,-20+wz*.22])-zero[s])
  if N in (7,9) and g>0:vec(t,a,[roll,0,0])
  else:vec(t,a,[0,0,g*roll])
  dx,up,dz,pitch=foot[:4];pos(t,'IK_Leg'+s,[dx,up,dz]);vec(t,'IK_Leg'+s,[pitch,foot[4] if len(foot)>4 else 8*g,0])
  pos(t,'PV_Leg'+s,[dx*1.3,up*.88,max(0,dz)*1.25])
  vec(t,'toe'+s,[-pitch*.25,0,0])
  for k,v in curl.items():
   if k.endswith(s):vec(t,k,v*cl*(.16 if g>0 and N in (7,9) else 1))
  if N==6:
   vec(t,'whisker'+s,[force*9,g*(6*force+cl*4),-lean*.3]);vec(t,'tusk'+s,[-3*force,0,0])
  if N==9:
   for j,m in enumerate(['inner','outer']):
    k='tendril_'+m+s;vec(t,k,[-10-force*(5+j*4),y*.08,g*(6+4*j+gear*3)])
    vec(t,k+'End',[7+force*9,0,g*(6+force*7)])
 if N==6:
  vec(t,'snout',[force*5,0,0]);vec(t,'winch',[gear,0,0])
 if N==9:
  vec(t,'pen',[7*force,-lean*.5,0]);vec(t,'cape',[9*force,0,lean*.4])
  pos(t,'unroll',unitvec(np.cross(P['scroll']-P['unroll'],[0,0,1]))*32*gear+[0,0,-18*gear])
def curves(data,linear=False):
 for plug,d in data.items():
  if not d:continue
  sel=om.MSelectionList().add(plug).getPlug(0);fn=anim.MFnAnimCurve();fn.create(sel)
  ts=sorted(d);values=[d[t] for t in ts]
  if fn.animCurveType==anim.MFnAnimCurve.kAnimCurveTA:values=np.radians(values)
  mode=fn.kTangentLinear if linear else fn.kTangentAuto
  fn.addKeys(om.MTimeArray([om.MTime(t,om.MTime.kNTSCField) for t in ts]),om.MDoubleArray(list(values)),mode,mode)
def armfollow():
 # Orient the palm down the actual forearm and allow the animator's axial twist.
 data={}
 for g,s in [(1,'_L'),(-1,'_R')]:
  if N in (7,9) and g>0:continue
  a='CTL_IK_Arm'+s;ro=om.MEulerRotation()
  for t,v in sorted(keys[a+'.rz'].items()):
   c.currentTime(t,update=True)
   q=om.MQuaternion(math.radians(v),om.MVector(*unitvec(P['wrist'+s]-P['elbow'+s])))
   ro=om.MTransformationMatrix(q.asMatrix()*dag('J_elbow'+s).inclusiveMatrix()).rotation().closestSolution(ro)
   for k,z in zip('xyz',deg(ro)):data.setdefault(a+'.r'+k,{})[t]=z
 curves(data)
def dock(t,point):
 c.currentTime(active['start']+t-1,update=True);m=mat('Zero_anchor')
 pos(t,'anchor',(np.r_[point,1]@np.linalg.inv(m))[:3])
 vec(t,'anchor',deg(om.MTransformationMatrix(om.MMatrix(m.ravel().tolist()).inverse()).rotation()))
def disc(t,x,y,z,spin=0,rel=1):
 write(t,'disc.Release',rel);pos(t,'disc',np.array([x,y,z])-P['disc'] if rel else [0,0,0]);vec(t,'disc',[0,spin,0])
if N==11:
 for nm in ['blue_drum_L','red_drum_R']:
  c.addAttr('CTL_'+nm,ln='Press',at='double',min=-.1,max=.35,k=True)
  if pair:continue
  obj='C11_'+nm+'_heart'
  pts=mesh(nm+'_heart')
  center=pts.mean(axis=0);axis=int(np.argmin(np.ptp(pts,axis=0)))
  radii=np.linalg.norm(np.delete(pts-center,axis,1),axis=1)
  delta=np.maximum(0,1-(radii/max(radii))**2)
  print('MEMBRANE',nm,axis,np.ptp(pts,axis=0),center,flush=True)
  target=c.duplicate(obj,rr=True)[0]
  f=dag(target);f.extendToShape();fn=om.MFnMesh(f)
  orig=fn.getPoints(om.MSpace.kWorld)
  for i in range(len(orig)):
   pt=orig[i];pt[axis]-=float(4*delta[i]);orig[i]=pt
  fn.setPoints(orig,om.MSpace.kWorld)
  bs=c.blendShape(target,obj,frontOfChain=True,name=nm+'_Membrane')[0]
  c.delete(target);c.setAttr(bs+'.supportNegativeWeights',1)
  c.connectAttr('CTL_'+nm+'.Press',bs+'.weight[0]')
for file in (['notation.py','equipment.py'] if pair else ['scores.py','notation.py','equipment.py']):exec((D/file).read_text(encoding='utf-8-sig'))
if pair:
 for partner in [N]+[j for j in (6,9,7,10,8,11) if j!=N]:exec((D/'receivers.py').read_text(encoding='utf-8-sig'))
else:choreograph((D/(str(N)+'.score')).read_text(encoding='utf-8-sig'))
if not pair:exec((D/'retake.py').read_text(encoding='utf-8-sig'))
bookend()
print('KEYS',len(index),flush=True)
end=offset-3
c.playbackOptions(min=1,max=end,ast=1,aet=end)
curves({k:d for k,d in keys.items() if not ('IK_Arm' in k and '.r' in k and not(N in (7,9) and '_L' in k))})
if not pair:exec((D/'elbow.py').read_text(encoding='utf-8-sig'))
if not pair:exec((D/'arcs.py').read_text(encoding='utf-8-sig'))
armfollow()
if not pair:exec((D/'cycle.py').read_text(encoding='utf-8-sig'))
if N==11 and not pair:exec((D/'exchange.py').read_text(encoding='utf-8-sig'))
if N==11 and not pair:
 for row in index:
  for nm in ('red_drum_R','blue_drum_L'):
   row[nm]=[round(c.getAttr('CTL_'+nm+'.Press',time=t),5) for t in range(row['start'],row['start']+row['total']+1)]
keys={}
if N==6 and not pair:
 for active in index:
  for t in range(1,active['total']+2):
   anchor(active['id'],t)
 # Blend the last cable eye into its moving socket in wrist space.
 for row in index:
  if row['id'] not in ('62','64'):continue
  for name,d in keys.items():
   if not name.startswith('CTL_anchor.'):continue
   a=row['start']+(1 if row['id']=='62' else 23)
   step=1 if row['id']=='62' else -1
   far=d[a+step*3]
   for j,w in enumerate((.12,.35,.68)):d[a+j*step]=far*w
 curves(keys,True)
exec((D/'support.py').read_text(encoding='utf-8-sig'))
c.currentTime(1);c.file(rename=str(O/'Motion.ma'));c.file(save=True,type='mayaAscii',force=True)
(O/'clips.json').write_text(json.dumps(dict(rows=index),ensure_ascii=False,indent=1),encoding='utf8')
print('SOURCE',len(index),end,flush=True)
local,world=sample(end);assert np.max(np.ptp(world,axis=0))>5;np.save(O/'world.npy',world)
c.currentTime(1);c.delete(c.ls(type='constraint') or []);
if N==6:c.delete(c.ls(type='curveInfo') or [])
c.delete('ANIMATION')
c.showHidden('J_root')
data={}
for row in index[:-1]:
 at=row['start']+row['total'];local[at]=local[at-1];local[at+1]=local[at+2]
for ji,(j,vals) in enumerate(zip(J,local.transpose(1,2,0))):
 for ch,seq in zip(('tx','ty','tz','rx','ry','rz'),vals):
  p=j+'.'+ch
  for link in c.listConnections(p,s=1,d=0,p=True) or []:c.disconnectAttr(link,p)
  if ch[0]=='r':seq=np.degrees(np.unwrap(seq))
  c.setAttr(p,float(seq[0]))
  if np.ptp(seq)>1e-6:data[p]=dict(enumerate(seq,1))
  elif pair:
   # Generic playback on a different prefab ignores constant non-bind attributes without curves.
   ref=rest[ji,'xyz'.index(ch[1])+(3 if ch[0]=='r' else 0)]
   if ch[0]=='r':ref=np.degrees(ref)
   if abs(ref-seq[0])>1e-5:data[p]={1:float(seq[0]),end:float(seq[0]),end+1:float(seq[0]),end+2:float(ref)}
if pair:c.playbackOptions(max=end+2,aet=end+2)
curves(data,True)
c.currentTime(1)
mel.eval('FBXResetExport; FBXExportInputConnections -v true; FBXExportBakeComplexAnimation -v false; FBXExportConstraints -v false; FBXExportSkins -v false; FBXExportCameras -v false; FBXExportLights -v false;')
c.select('J_root',r=True)
mel.eval('FBXExport -f "'+(O/(unit+'.fbx')).as_posix()+'" -s;')
print('DONE',flush=True);st.uninitialize()

