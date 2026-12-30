from skin import *
from pathlib import Path
import csv,json,hashlib
prev=D.parent/'Rebuild15';root=D.parents[4]
snapshot=np.load(prev/'keys.npz')
assert np.array_equal(snapshot['pos'],pos[:,:83]) and np.array_equal(snapshot['mat'],mat[:,:83])
assert (D/'sculpt.npy').read_bytes()==(prev/'sculpt.npy').read_bytes()
cols=[];channels={};frames=[]
for r in rows:frames.extend((r['id'],i+1,r['start']+i) for i in range(r['total']))
ids=np.array([f for _,_,f in frames]);assert len(ids)==7036
def length(x):return np.linalg.norm(x,axis=-1)
for s in ['_R','_L']:
 for k,a,e,t in [('upperArm','shoulder','elbow',[('arm',24,36)]),('forearm','elbow','wrist',[('arm',24,36)]),('thigh','hip','knee',[('trousers',28,42)]),('shin','knee','ankle',[('trousers',28,42),('sock',21,4)])]:
  label=k+s;channels[label]=[];j=names.index(a+s);h=names.index(e+s)
  axis=P[h]-P[j]
  for cloth,n,count in t:
   rings=[np.arange(part(cloth+s).start+g*n,part(cloth+s).start+(g+1)*n)for g in range(count)]
   for ri,sel in enumerate(rings):
    center=v[sel].mean(0)
    u=(center-P[j])@axis/(axis@axis)
    if .25<=u<=.75:
     channels[label].append(len(cols));cols.append((label,j,h,sel,center,cloth,ri,u))
  assert channels[label]
def calc(dir0):
 pts=[];rev=np.load(dir0/'rev.npy')
 for start in [0,4,55,103,148]:
  batch=list(csv.reader(open(dir0/f'JointPlay/play{start}.csv',encoding='utf-8-sig')))
  n=sum(int(x[1]) for x in batch)
  raw=np.memmap(root/f'Temp/AShan{dir0.name}Full{start}.bin',dtype='f',mode='r').reshape(n,40571,3)
  groups=[]
  for offset in range(0,n,144):
   block=raw[offset:offset+144]
   groups.append(np.stack([block[:,rev[x[3]]].mean(axis=1,dtype=np.float64) for x in cols],axis=1)*[-100,100,100])
  pts.extend(groups)
 Z=np.concatenate(pts,axis=0)
 vals=[]
 for l,(_,j,h,sel,center,*_) in enumerate(cols):
  # Subtract the rest shape after a rigid transform. Isolate only the transverse component.
  expect=(mat[ids,j]@(center-P[j]))+pos[ids,j]
  axis=pos[ids,h]-pos[ids,j];axis/=length(axis)[:,None]
  vals.append(length(np.cross(Z[:,l]-expect,axis))*10)
 return np.stack(vals,axis=1)
A=calc(prev);B=calc(D)
by={};byclip={};angle=0
for tag in ('upperArm','forearm','thigh','shin'):
 sel=channels[tag+'_L']+channels[tag+'_R']
 def describe(u):
  v0=u[:,sel];i,j=np.unravel_index(v0.argmax(),v0.shape)
  return dict(mean=float(v0.mean()),p95=float(np.percentile(v0,95)),max=float(v0.max()),worst=frames[i][:2],ring=cols[sel[j]][6])
 by[tag]=dict(rings=len(sel),V15=describe(A),V16=describe(B))
 print(tag,*(round(by[tag][f'V{x}'][q],3)for q in ('mean','p95','max')for x in [15,16]),flush=True)
with open(D/'Axis7036.csv','w',newline='',encoding='utf-8-sig')as file:
 w=csv.writer(file);w.writerow(['id','frame']+[f'{label}_v{q}_peak_mm' for label in channels for q in [15,16]])
 data=np.array([arr[:,sel].max(1)for sel in channels.values()for arr in [A,B]]).T
 for i,(code,t,f) in enumerate(frames):w.writerow([code,t,*data[i].round(5)])
with open(D/'Axis197.csv','w',newline='',encoding='utf-8-sig')as file:
 w=csv.writer(file);w.writerow(['id','name','frames','jointDeltaMm','v15_mean_mm','v16_mean_mm','v15_peak_mm','v16_peak_mm']);t=0
 for r in rows:
  g=slice(t,t+r['total']);t+=r['total']
  byclip[r['id']]=[A[g].mean(),B[g].mean()]
  w.writerow([r['id'],r['name'],r['total'],0,*np.round([A[g].mean(),B[g].mean(),A[g].max(),B[g].max()],5)])
total=0;delta=[]
for i in [0,4,55,103,148]:
 a,b=[np.fromfile(q/f'JointPlay/joints{i}.bin',dtype='f').reshape(-1,k,3) for q,k in [(prev,83),(D,87)]]
 oldNames=(prev/'JointPlay/bones.txt').read_text(encoding='utf-8-sig').splitlines()
 newNames=(D/'JointPlay/bones.txt').read_text(encoding='utf-8-sig').splitlines()
 b=b[:,[newNames.index(n)for n in oldNames]]
 delta.extend(length(a-b).max(1)*1000);total+=len(b)
print('joint diff mm',max(delta),'improved',sum(y<x for x,y in byclip.values()))
assert max(delta)<.05 and total==7036
result=dict(stationCount=len(cols),maxJointDeltaMm=float(max(delta)),improved=sum(bool(y<x) for x,y in byclip.values()),overall=[A.mean(),B.mean()],segments=by)
(D/'Axes.json').write_text(json.dumps(result,indent=1))
np.savez_compressed(D/'AxisSamples.npz',before=A,after=B,stations=[str((l,g,i,round(float(u),4))) for l,_,_,_,_,g,i,u in cols])
