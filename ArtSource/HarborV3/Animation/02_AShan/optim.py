from skin import *
import subprocess
from scipy.optimize import minimize
def optimize(k):
 s=part(k);js,w=weights[k];w=np.array(w)
 tri0=tri[(tri[:,0]>=s.start)&(tri[:,0]<s.stop)]-s.start
 edges=np.unique(np.sort(np.concatenate([tri0[:,[i,(i+1)%3]] for i in range(3)]),1),axis=0)
 i,j=edges.T;u=v[s];length=np.linalg.norm(u[i]-u[j],axis=1)
 ids=np.argsort(-w,axis=1)[:,:2];N=np.array([names.index(l) for l in js])
 first,second=N[ids].T
 x0=w.max(1)
 x=x0.copy()
 def evalat(t,j):
  return np.einsum('tnij,nj->tni',mat[t[:,None],j],u-P[j])+pos[t[:,None],j]
 # Active constraint exchange. Keep the same two influences per vertex.
 ix=np.empty(0,dtype=int);t0=np.empty(0,dtype=int)
 m0=np.load(D/'Final.npz');a=m0['metrics'];l=m0['labels'].tolist()
 cols=[j for j,g in enumerate(l) if g.startswith(k) and g.endswith(('.max','.min'))]
 samples=np.unique(np.r_[np.arange(0,len(pos),93),*[np.argsort(a[:,g] if l[g].endswith('.min') else -a[:,g])[:40] for g in cols],*[frame(i,f) for i,f in [('40',10),('40',15),('88',40),('A18',6),('58',13),('B18',14)]]])
 q1=evalat(samples,first);q2=evalat(samples,second)
 for epoch in range(15):
  worst=np.zeros(len(edges));when=np.zeros(len(edges),int)
  for t in [samples]:
   q=q1*x[:,None]+q2*(1-x[:,None])
   ratio=np.sqrt(np.sum((q[:,i]-q[:,j])**2,2))/length
   e=np.maximum(ratio-1.43,.51-ratio);m=e.max(0);mask=m>worst;worst[mask]=m[mask];when[mask]=t[e.argmax(0)[mask]]
  active=np.flatnonzero(worst>0)
  if not len(active) or (worst.max()<.006 and epoch>3):break
  ix=np.r_[ix,active];t0=np.r_[t0,when[active]]
  ids0=np.unique(ix*len(pos)+t0);ix=ids0//len(pos);t0=ids0%len(pos)
  a,b=i[ix],j[ix];d=length[ix,None]
  def at(idx,h):return np.einsum('nij,nj->ni',mat[t0,h[idx]],u[idx]-P[h[idx]])+pos[t0,h[idx]]
  A=at(a,second);B=at(b,second)
  base=(A-B)/d;U=(at(a,first)-A)/d;V=(B-at(b,first))/d
  def fun(x):
   p=base+U*x[a,None]+V*x[b,None]
   r=np.linalg.norm(p,axis=1);err=r-np.clip(r,.51,1.43)
   diff=p*(err/np.maximum(r,1.e-8))[:,None]
   g=np.bincount(a,(diff*U).sum(1),len(x))+np.bincount(b,(diff*V).sum(1),len(x))
   return .5*((err**2).sum()+.11*((x-x0)**2).sum()),g+.11*(x-x0)
  x=minimize(fun,x,jac=True,method='L-BFGS-B',bounds=[(max(.17,q-.106),min(1,q+.106)) if q<.99999 else (1,1) for q in x0],options={'maxiter':80}).x
  print(k,epoch,len(active),worst.max(),flush=True)
 w*=0
 w[np.arange(len(x)),ids[:,0]]=x;w[np.arange(len(x)),ids[:,1]]=1-x
 weights[k]=[js,w.tolist()]
exec((D/'refine.py').read_text(encoding='utf8').split('json.dump(weights')[0])
for k in ['arm_L','arm_R','trousers_L','trousers_R','pants_seat','jacket','zip_edge_L','zip_edge_R']:optimize(k)
json.dump(weights,open(D/'weights_opt.json','w'))
