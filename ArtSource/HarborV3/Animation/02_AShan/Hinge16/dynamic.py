from pathlib import Path
import numpy as np,json,sys
from scipy.spatial.transform import Rotation as R
D=Path(__file__).resolve().parent;before=D.parent/'Axes16'
sk=json.load(open(before/'skeleton.json'));W=json.load(open(before/'weights.json'))
labels=list(sk)
K=.342
for s in ('_L','_R'):
 j,q=W['arm'+s];q=np.array(q);r=np.zeros((len(q),7));r[:,:5]=q
 for l,x in enumerate(['upperFold','lowerFold']):
  sk[x+s]=['elbow'+s,sk['elbow'+s][1]]
  j.append(x+s)
  primary=2*l
  cut=(q[:,primary]>0)&(q[:,1]>0)
  c=q[cut,1]
  r[cut,1]=np.maximum(0,(c-K)/(1-K))
  r[cut,primary]=np.maximum(0,(K-c)/K)
  r[cut,l+5]=1-r[cut,1]-r[cut,primary]
 r[r<1.e-6]=0;r/=r.sum(1)[:,None]
 W['arm'+s]=[j,r.tolist()]
json.dump(sk,open(D/'skeleton.json','w'));json.dump(W,open(D/'weights.json','w'))
for fname in ['keys.npz','StressKeys08.npz']:
 z=np.load(before/fname);st=fname.startswith('Stress')
 pos,mat,data=[z[k]for k in ['pos','mat','rows' if st else 'data']]
 for s in ['_L','_R']:
  a,b,c=[labels.index(k+s) for k in ['shoulder','elbow','elbowCushion']]
  curve=R.from_matrix(mat[:,a].transpose(0,2,1)@mat[:,b]).as_rotvec()
  angle=np.rad2deg(np.linalg.norm(curve,axis=1))
  f=np.clip((np.cos(np.radians(39))-np.cos(np.radians(angle*.5)))/(np.cos(np.radians(39))-np.cos(np.radians(63))),0,1)
  f=.097+(K-.097)*f*f*(3-2*f)
  for l in [0,1]:
   # Both auxiliary joints share the exact elbow pivot, parented to elbow.
   q=R.from_rotvec(curve*((-.5*f if l else -1+.5*f)[:,None]))
   d=np.zeros_like(data[:,0]);d[:,3:]=np.degrees(np.unwrap(q.as_euler('xyz'),axis=0))
   mat=np.concatenate((mat,(mat[:,b]@q.as_matrix())[:,None]),axis=1)
   pos=np.concatenate((pos,pos[:,b,None]),axis=1)
   data=np.concatenate((data,d[:,None]),axis=1)
 if st:np.savez(D/fname,pos=pos,mat=mat,rows=data,joints=['J_'+x for x in sk])
 else:np.savez(D/fname,pos=pos,mat=mat,data=data,names=list(sk))

# Shoulder girdle clears the rear waist strap in the deep review. No angular edits.
z=np.load(D/'StressKeys08.npz');seq={k:z[k] for k in z.files}
cl='clavicle_L';ch=labels.index(cl);par=labels.index(sk[cl][0]);sub=[cl]
for k in sub:sub.extend([u for u in sk if sk[u][0]==k])
sel=[list(sk).index(k) for k in sub]
x=.48*np.maximum(0,1-np.abs((np.arange(121)-3)/3.0)**2)**2
seq['rows'][:,ch,0]+=x
seq['pos'][:,sel]+=seq['mat'][:,par,None,:,0]*x[:,None,None]
np.savez(D/'StressKeys08.npz',**seq)

