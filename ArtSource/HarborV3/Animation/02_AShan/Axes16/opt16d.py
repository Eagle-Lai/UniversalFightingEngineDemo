from skin import *
from scipy.optimize import minimize
from scipy.spatial.transform import Rotation
def dot(a,b):return np.einsum('...i,...i->...',a,b)
def norm(a):return np.sqrt(dot(a,a))
extra=np.load(D/'StressKeys08.npz')
M=np.concatenate([mat,extra['mat']]);X=np.concatenate([pos,extra['pos']])
def optimise(side,zone):
 arm=zone=='arm';hip=zone=='hip'
 key=('arm' if arm else 'trousers')+side
 s=part(key);V=v[s];j,q=weights[key];q=np.array(q)
 def bone(name):return names.index(name+side if name!='pelvis' else name)
 a,b,c=[bone(k)for k in (['shoulder','elbow','elbowCushion'] if arm else ['pelvis','hip','hipCushion'] if hip else ['hip','knee','kneeCushion'])]
 r=Rotation.from_matrix(M[:,a].transpose(0,2,1)@M[:,b]).as_rotvec()
 z=norm(r)
 if hip:
  frames=[z.argmax()]
  for i in range(5):
   gap=np.min(norm(r[:,None]-r[frames]),axis=1);frames.append(np.argmax(gap*(z**2)))
 else:frames=[z.argmax(),np.argmax(z[:len(pos)])]
 raw=tri[(tri[:,0]>=s.start)&(tri[:,0]<s.stop)]-s.start
 if arm:
  t=P[b]-P[a];u=(V-P[b])@(t/norm(t))
  active=(u>-14.2)&(u<14.3)
  rigid=np.where(u<0,0,2);helper=1;rad=5.0
 elif hip:
  u=V[:,1]-P[b,1];active=(u>-20)&(u<0)
  rigid=np.full(len(V),2);helper=3;rad=10.
 else:
  u=P[b,1]-V[:,1];active=(u>-17.5)
  rigid=np.where(u<0,2,0);helper=1;rad=8.
 active&=(q[:,helper]+q[np.arange(len(V)),rigid]>.9999999)
 allowed=np.flatnonzero(active)
 F=raw[active[raw].any(1)]
 subset,ind=np.unique(F,return_inverse=True);ind=ind.reshape(F.shape)
 allow=np.searchsorted(subset,allowed)
 n=len(subset);u0=q[subset,helper].copy()
 f,g,h=ind.T;edges=np.unique(np.sort(np.concatenate([ind[:,[0,1]],ind[:,[1,2]],ind[:,[2,0]]]),axis=1),axis=0);ef,eg=edges.T
 B=V[subset];l=norm(B[ef]-B[eg]);N=np.cross(B[g]-B[f],B[h]-B[f]);N/=dot(N,N)[:,None]
 Vx=B[None];initial=np.zeros((len(frames),n,3));rot=np.zeros((len(frames),n,3,3))
 for i,name in enumerate(j):
  jj=names.index(name);w=q[subset,i]
  mat0=M[frames,jj]
  initial+=((Vx-P[jj])@mat0.transpose(0,2,1)+X[frames,jj,None])*w[None,:,None]
  rot+=mat0[:,None]*w[None,:,None,None]
 basej=np.array([names.index(j[ii]) for ii in rigid[subset]])
 diff=M[frames,c,None]-M[frames][:,basej]
 vel=(Vx-P[c])@M[frames,c].transpose(0,2,1)+X[frames,c,None]-np.einsum('mnik,nk->mni',M[frames][:,basej],B-P[basej])-X[frames][:,basej]
 vel[:,~active[subset]]=0;diff[:,~active[subset]]=0
 n0=np.einsum('mfij,fj->mfi',rot[:,f],N);dn=np.einsum('mfij,fj->mfi',diff[:,f],N)
 init=u0[allow];d=abs(u[allowed])/rad
 cost=.75+np.clip(d,0,2)**2*1.35
 shaft=(np.clip((d-.48)/.95,0,1)**2.8)*(40 if arm else (25 if hip else 42))
 cutoff=14.0 if arm else (17.3 if hip else 16.6)
 hard=(abs(u[allowed])>=cutoff)
 if not hip:
  d0=(P[b]-P[a]);d0/=norm(d0)
  if not arm:d0=np.array([0.,-1.,0.])
  axis=M[frames,c]@d0
  sign=np.sign(u[allowed])
  d1=dot(initial[:,allow]-X[frames,b,None],axis[:,None])*sign
  dd=dot(vel[:,allow],axis[:,None])*sign
  rest=np.abs(u[allowed])
  high=np.minimum(rest,8)*(.081 if arm else .075)
  lb=np.max(np.where(dd>.01,(high-d1)/np.maximum(dd,.01)+init,0),0)
  low=np.clip(lb,0,1)
  inside=np.clip((V[allowed,2] if arm else -V[allowed,2]+1.8)/rad,0,1)
  shaft*=1-.96*inside**1.2
 else:low=np.zeros(len(init))
 init0=init.copy()
 limit=np.where(hard,0.,1.)
 cost[hard]=0

 def func(w):
  change=np.zeros(n);change[allow]=w-init
  Y=initial+vel*change[None,:,None]
  A=Y[:,g]-Y[:,f];B1=Y[:,h]-Y[:,f]
  cross=np.cross(A,B1);ref=n0+dn*change[f][None,:,None]
  area=dot(cross,ref)
  d=np.minimum(0,area-.205)
  U=Y[:,ef]-Y[:,eg];L=norm(U)/l
  e=(L-np.clip(L,.345,1.74 if not hip else 1.8))
  value=dot(cost,(w-init)**2)+dot(shaft+.05,w*w)+(680*d**2+0.015*(area-1)**2).sum()+(85*e**2+.085*(L-1)**2).sum()
  du=1360*d+.03*(area-1)
  dx=np.cross(B1,ref);dy=np.cross(ref,A)
  dv=U*((170*e+.17*(L-1))/(L*l*l+1e-12))[:,:,None]
  def acc(idx,val):return np.bincount(idx,weights=val.sum(0),minlength=n)
  grad=acc(ef,dot(dv,vel[:,ef]))-acc(eg,dot(dv,vel[:,eg]))+acc(f,du*(dot(cross,dn)-dot(dx+dy,vel[:,f])))+acc(g,du*dot(dx,vel[:,g]))+acc(h,du*dot(dy,vel[:,h]))
  return value,grad[allow]+2*cost*(w-init)+2*(shaft+.05)*w
 res=minimize(func,init,method='L-BFGS-B',jac=True,bounds=[(lo,max(lo,hi))for lo,hi in zip(low,limit)],options={'maxiter':160,'ftol':1e-8,'maxcor':10})
 q[allowed,helper]=res.x;q[allowed,rigid[allowed]]=1.-res.x
 q[q<.00001]=0;q/=q.sum(1,keepdims=True)
 weights[key]=[j,q.tolist()]
 print(side,zone,res.nit,res.fun,flush=True)
for side in ['_L','_R']:
 for zone in ['arm','knee','hip']:optimise(side,zone)
json.dump(weights,open(D/'weights.json','w'))
