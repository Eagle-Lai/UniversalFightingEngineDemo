from skin import *
from scipy.spatial.transform import Rotation as R
prev=D.parent/'Rebuild15'
weights=json.load(open(prev/'weights.json'))
def sat(x):return np.clip(x,0,1)
def smooth(x):
 x=sat(x);return x*x*(3-2*x)
def unit(x):return x/np.linalg.norm(x)
def hinge(s,y,arm):
 # Distance along the shaft and signed depth in the bend plane, in centimetres.
 outer,side,inner=(5.45,3.35,14.7) if arm else (8.8,5.6,16.9)
 radius=5.25 if arm else 8.4
 d=sat(y/radius)
 width=side+(outer-side)*sat(-y/radius)**1.25+(inner-side)*d**1.35
 u=sat(abs(s)/width)
 # Preserve more arc length on the inside than on the extension side.
 q=u+(1-u)*u*u*(.93-.30*d)
 return q
for side in ['_R','_L']:
 def pivot(k):return P[names.index(k+side)]
 a,e,w=[pivot(k) for k in ['shoulder','elbow','wrist']]
 k='arm'+side;j,_=weights[k];q=v[part(k)]-e
 x=q@unit(w-e);y=q[:,2]
 d=hinge(x,y,True);u=sat((x-15.2)/9.65)
 profile=np.where(x<0,1-d,1+d)+u
 profile=np.where(x>25.8,3+smooth((x-25.8)/2.2),profile)
 weights[k]=[j,np.maximum(0,1-abs(profile[:,None]-np.arange(5))).tolist()]
 h,e,w=[pivot(k) for k in ['hip','knee','ankle']]
 k='trousers'+side;j,W0=weights[k];W0=np.array(W0);q=v[part(k)]-e
 x=-q[:,1];y=-q[:,2]+.15*x*(1 if side=='_R' else 1)
 d=hinge(x,y,False)
 W=np.zeros_like(W0);W[:,0]=np.where(x>0,d,0);W[:,1]=1-d;W[:,2]=np.where(x<=0,d,0)
 c=v[part(k)]-h
 span=10.2+9.3*sat(c[:,2]/11.0)+2.6*sat(-c[:,2]/11.)
 u=sat(-c[:,1]/span)
 hip=u+.88*u*u*(1-u)
 mask=(x<-18)&(c[:,1]<0)
 W[mask,2]=hip[mask];W[mask,3]=1-hip[mask];W[c[:,1]>=0]=W0[c[:,1]>=0]
 weights[k]=[j,W.tolist()]
 k='sock'+side;j,W=weights[k];W=np.array(W)
 u=smooth((v[part(k)][:,1]-5)/7.9);W[:,0]=1-u;W[:,1]=u
 weights[k]=[j,W.tolist()]
for k,(j,W)in weights.items():
 W=np.array(W);assert abs(W.sum(1)-1).max()<.00001 and (W>1.e-7).sum(1).max()<=2,k
json.dump(weights,open(D/'weights.json','w'))
# Replay the original high-angle review as a regression against the same skeleton.
z=np.load(D.parent/'Rig14'/'StressKeys08.npz');a={k:z[k] for k in z.files}
assert a['joints'].tolist()==['J_'+k for k in names]
for s in ['_R','_L']:
 b,i,p=[names.index(k+s) for k in ['elbow','twist','wrist']]
 axis=unit(P[p]-P[b])
 q=R.from_matrix(a['mat'][:,b].transpose(0,2,1)@a['mat'][:,i]).as_quat()
 q[:,:3]=(q[:,:3]@axis)[:,None]*axis
 spin=R.from_quat(q);a['mat'][:,i]=a['mat'][:,b]@spin.as_matrix()
 a['rows'][:,i,3:]=spin.as_euler('xyz',degrees=True)
np.savez(D/'StressKeys08.npz',**a)
