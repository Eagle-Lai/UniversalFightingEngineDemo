"""Fit longitudinal skin falloff against joint matrices from the neutral and stress clips."""
import numpy as np,json
from pathlib import Path
from scipy.optimize import minimize
D=Path(__file__).resolve().parents[1]
Z=np.load(D/'poses.npz');M=np.load(D/'02_AShan_mesh.npz')
N=Z['names'].tolist();B=M['bounds'];T=M['tri'];J=Z['joints'].tolist()
A=Z['matrices'].reshape(len(Z['matrices']),-1,4,4);A=np.linalg.inv(A[0])@A
V=Z['points'][0].astype(float);P={k:np.array(v[1])for k,v in json.load(open(D/'skeleton.json')).items()}
out={}
def fit(n,bones,q):
 i=N.index(n);p=V[B[i]:B[i+1]]
 t=T[(T[:,0]>=B[i])&(T[:,0]<B[i+1])]-B[i]
 edges=np.unique(np.sort(np.vstack([t[:,[i,(i+1)%3]] for i in range(3)]),1),axis=0)
 a,b=edges.T;ref=np.linalg.norm(p[a]-p[b],axis=1)
 sel=ref>.15;a,b,ref=a[sel],b[sel],ref[sel]
 L=len(bones);F=A[:,[J.index('J_'+s) for s in bones]]
 X=np.einsum('vj,tkjc->tvkc',np.c_[p,np.ones(len(p))],F[:,:,:,:3])
 k=np.arange(len(q))
 def sample(q,idx):
  j=np.clip(np.floor(q).astype(int),0,L-2);x=X[idx][:,k,j];delta=X[idx][:,k,j+1]-x
  return x+delta*(q-j)[None,:,None],delta
 def run(w,full=False):
  y,dy=sample(w,slice(None) if full else times);e=y[:,a]-y[:,b]
  ell=np.sqrt(np.sum(e*e,axis=2)+1e-12);ratio=ell/ref
  if full:return ratio
  d=ratio-1;r=np.maximum(d-.23,0)+np.minimum(d+.32,0)
  loss=(r**4+.002*d*d).sum()+.026*((w-q)**2).sum()
  grad=((4*r**3+.004*d)/(ell*ref))[:,:,None]*e
  g=np.bincount(a,(grad*dy[:,a]).sum((0,2)),len(q))-np.bincount(b,(grad*dy[:,b]).sum((0,2)),len(q))
  return loss,g+.052*(w-q)
 times=np.array([5,10,15,22,27,29,41,49,60,79,99,105,109,114])
 w=q.copy()
 for iteration in range(3):
  lo=np.maximum(q-.31,0);hi=np.minimum(q+.31,L-1)
  rigid=(q==0)|(q==L-1);lo[rigid]=hi[rigid]=q[rigid]
  w=minimize(run,w,jac=True,bounds=list(zip(lo,hi)),method='L-BFGS-B',options=dict(maxiter=65,ftol=2e-8)).x
  r=run(w,True);print(n,iteration,r.min(),r.max(),flush=True)
  times=np.unique(np.r_[times,np.argsort(r.max(1))[-4:],np.argsort(r.min(1))[:4]])
 out[n]=[bones,w.tolist(),p.tolist()]
import sys
if 'digits' in sys.argv or 'seat' in sys.argv:out=json.load(open(D/'falloff.json'))
if 'seat' in sys.argv:
 n='pants_seat';i=N.index(n);x,y,z=V[B[i]:B[i+1]].T
 w=np.clip((93-y)/15,0,1)*np.clip(x/9,-1,1)
 fit(n,['hipCushion_R','pelvis','hipCushion_L'],1+w)
 json.dump(out,open(D/'falloff.json','w'));sys.exit()
for s in ['_L','_R']:
 for part in ([] if 'digits' in sys.argv else ['arm','trousers']):
  n=part+s;i=N.index(n);p=V[B[i]:B[i+1]]
  if part=='arm':
   a,b,c=[P[j+s] for j in ['shoulder','elbow','wrist']]
   q=(p-b)@((c-a)/np.linalg.norm(c-a))
   fit(n,[j+s for j in ['shoulder','elbowCushion','elbow','twist','wrist']],np.interp(q,[-12,0,11,20,27.5],range(5)))
  else:
   fit(n,['knee'+s,'kneeCushion'+s,'hip'+s,'hipCushion'+s,'pelvis'],np.interp(p[:,1],[35,47,60,87,100],range(5)))
 for digit in ['index','middle','little','ringFinger','thumb']:
  n=digit+s;i=N.index(n);p=V[B[i]:B[i+1]]
  line=p[:128].reshape(16,8,3).mean(1)
  q=np.linalg.norm(p[:,None]-line,axis=2).argmin(1).astype(float);q[:128]=np.repeat(np.arange(16),8)
  fit(n,['palm'+s]+[digit+str(j)+s for j in range(1,4)],np.interp(q,[0,2.8,7.5,12.5],range(4)))
json.dump(out,open(D/'falloff.json','w'))


