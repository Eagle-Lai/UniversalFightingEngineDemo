from skin import *
import ctypes as ct
exec((D/'extended.py').read_text().split('out=np.zeros')[0])
original=np.load(D/'Round06/Stress/poses.npz')
m=original['matrices'].reshape(121,len(names),4,4)
pos=m[:,:,3,:3].copy();mat=m[:,:,:3,:3].transpose(0,1,3,2);seq=original['rows'].copy()
def evalarm(side):
 a,j,b,flex,ec=[names.index(k+side) for k in ['shoulder','elbow','wrist','flex','elbowCushion']]
 def unit(p):return p/np.maximum(np.linalg.norm(p,axis=-1,keepdims=True),1e-9)
 out=unit(unit(pos[:,j]-pos[:,a])+unit(pos[:,j]-pos[:,b]))
 bend=np.linalg.norm(unit(pos[:,j]-pos[:,a])+unit(pos[:,j]-pos[:,b]),axis=1)
 scale=np.clip((bend-1.08)/.8,0,1)[:,None]**1.4
 sub=part('arm'+side);sel=(tri[:,0]>=sub.start)&(tri[:,0]<sub.stop)
 ts=tri[sel]-sub.start;gr=group[sel]
 lib=ct.CDLL(str(D/'check.dll'))
 def score(p):
  aa=[np.ascontiguousarray(a,dtype=d) for a,d in zip([v[sub],P,idx[sub],w[sub],mat,p,ts,gr,[[keys.index('arm'+side+'up'),keys.index('arm'+side+'low')]]],'ddidddiii')]
  o=np.zeros((len(p),len(keys)*4+2))
  lib.check(len(p),len(P),len(v[sub]),len(ts),len(keys),1,*[ct.c_void_p(x.ctypes.data) for x in aa+[o]])
  q=o[:,[keys.index('arm'+side+r)*4 for r in ['up','mid','low']]]
  rev=o[:,2:-2:4].sum(1);contact=o[:,-2]
  return q.min(1).min(),o[:,1:-2:4].max(),rev.sum(),contact.sum()
 from scipy.optimize import minimize
 skin.__globals__.update(mat=mat,pos=pos)
 p=pos.copy()
 w0=W[sub][:,[ec,flex]]
 mask=(v[sub][ts][:,:,1].mean(1)>99)&(v[sub][ts][:,:,1].mean(1)<119)
 t=ts[mask]
 A,B,C=v[sub][t].transpose(1,0,2);n=np.cross(B-A,C-A)
 n/=np.maximum((n*n).sum(1)[:,None],1.e-12)
 I,J,K=t.T
 E=np.unique(np.sort(np.concatenate([t[:,[i,(i+1)%3]] for i in range(3)]),1),axis=0)
 i,h=E.T;length=np.linalg.norm(v[sub][i]-v[sub][h],axis=1)
 d1=w0[J]-w0[I];d2=w0[K]-w0[I];d3=(w0[i]-w0[h])/length[:,None]
 for f in range(121):
  u=skin(f)[sub];ref=np.einsum('ji,ikl,jl->jk',W[sub][I],mat[f],n,optimize=True)
  e1=u[J]-u[I];e2=u[K]-u[I];e3=(u[i]-u[h])/length[:,None]
  def objective(x):
   z=x.reshape(2,3);a=e1+d1@z;b=e2+d2@z;c=e3+d3@z
   area=np.sum(np.cross(a,b)*ref,axis=1)
   eta=np.minimum(area-.078,0)
   r=np.linalg.norm(c,axis=1)
   err=r-np.clip(r,.46,1.63)
   g=d1.T@(np.cross(b,ref)*eta[:,None])+d2.T@(np.cross(ref,a)*eta[:,None])
   grad=g+.012*d3.T@(c*(err/np.maximum(r,1e-10))[:,None])+.0008*z
   return .5*(eta@eta+.012*(err@err)+.0008*(x@x)),grad.ravel()
  x=minimize(objective,np.zeros(6),jac=True,method='L-BFGS-B',bounds=[(-3,3)]*6,options={'maxiter':70}).x.reshape(2,3)
  p[f,[ec,flex]]+=x
 print(side,score(pos),score(p),np.linalg.norm(p-pos,axis=-1).max(),flush=True)
 for k,parent in [(ec,a),(flex,j)]:
  seq[:,k,:3]+=np.einsum('nji,nj->ni',mat[:,parent],p[:,k]-pos[:,k])
  pos[:,k]=p[:,k]
for side in ['_R','_L']:evalarm(side)
m[:,:,3,:3]=pos
np.savez(D/'StressKeys.npz',matrices=m.reshape(121,len(names),16),rows=seq,names=original['names'],joints=original['joints'])
