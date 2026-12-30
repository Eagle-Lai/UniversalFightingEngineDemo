import numpy as np,json,sys
from pathlib import Path
from scipy.spatial import cKDTree
D=Path(__file__).resolve().parents[1]
folder=Path(sys.argv[1]) if len(sys.argv)>1 else D
M=np.load(folder/'02_AShan_mesh.npz');Z=np.load(folder/'poses.npz')
v=Z['points'];names=Z['names'].tolist();t=M['tri'];b=M['bounds']
assert b[-1]==v.shape[1]
idx={n:t[(t[:,0]>=b[i])&(t[:,0]<b[i+1])] for i,n in enumerate(names)}
out={}
dot=lambda a,b:np.sum(a*b,axis=-1)
def cross(a,b):
 # Non-coplanar segment/triangle test in double precision
 p,q,r=b.transpose(1,0,2);d=q-p;e=r-p;normal=np.cross(d,e)
 result=np.zeros(len(p),bool)
 for i in range(3):
  o=a[:,i];s=a[:,(i+1)%3]-o;h=np.cross(s,e);det=dot(d,h);u=o-p
  inv=1/np.where(abs(det)>1.e-11,det,1e30);x=dot(u,h)*inv;k=np.cross(u,d);y=dot(s,k)*inv;z=dot(e,k)*inv
  result|=(x>1e-6)&(y>1e-6)&(x+y<.999999)&(z>1e-6)&(z<.999999)
 return result
def hit(a,b):
 lo=np.maximum(a.min((0,1)),b.min((0,1)));hi=np.minimum(a.max((0,1)),b.max((0,1)))
 if (lo>hi).any():return 0
 def cut(x):return x[((x.max(1)>=lo)&(x.min(1)<=hi)).all(1)]
 a=cut(a);b=cut(b)
 if min(len(a),len(b))==0:return 0
 x=a.mean(1);y=b.mean(1);r=np.linalg.norm(a-x[:,None],axis=2).max(1);s=np.linalg.norm(b-y[:,None],axis=2).max(1)
 pairs=cKDTree(y).query_ball_point(x,r+s.max()+1e-4)
 i=np.repeat(np.arange(len(x)),[len(z)for z in pairs]);j=np.array([k for z in pairs for k in z],int)
 A=a[i];B=b[j];ix=((A.min(1)<=B.max(1))&(B.min(1)<=A.max(1))).all(1)
 A=A[ix].astype(float);B=B[ix].astype(float)
 return int((cross(A,B)|cross(B,A)).sum())
out['hits']={}
pairs=[('hood_welt','collar'),('hood_welt','collar_lip'),('glove_L','glove_R'),('cuff_L','cuff_R'),('pouch','draw_loop')]
for s in ['_L','_R']:
 pairs+=[(n+s,m)for n in ['arm','glove','cuff','lamp_case'] for m in ['hood','face','pouch','pocket']]
 pairs+=[('trousers'+s,m) for m in ['pouch','pocket','pouch_zip','pull_L','pull_R']]+[('sole'+s,'trousers'+('_L' if s=='_R' else '_R'))]
for n,m in pairs:
 h=[hit(p[idx[n]],p[idx[m]]) for p in v];out['hits'][n+' / '+m]=h
 if max(h):print(n,m,max(h),[i+1 for i,j in enumerate(h)if j][:16],flush=True)
out['edges']={}
for n in names:
 T=idx[n];e=np.unique(np.sort(np.vstack([T[:,[i,(i+1)%3]]for i in range(3)]),1),axis=0)
 r=np.linalg.norm(v[:,e[:,0]]-v[:,e[:,1]],axis=2);r=r[:,r[0]>.2]
 if r.size:
  r/=r[0].copy();out['edges'][n]=[float(r.min()),float(r.max()),int(r.argmax()//r.shape[1]+1)]
  if r.max()>1.35:print(n,out['edges'][n])
json.dump(out,open(D/('V1/collision.json' if folder!=D else 'collision.json'),'w'))

