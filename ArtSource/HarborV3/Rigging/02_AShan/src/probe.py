from pathlib import Path
exec(Path(__file__).with_name('contact.py').read_text().split("out['hits']")[0])
A=Z['matrices'].reshape(121,-1,4,4);J=Z['joints'].tolist()
bones=json.load(open(D/'falloff.json'))
from scipy.optimize import minimize
out={}
for s in ['_L','_R']:
 for part,mid,rows,cols in [('arm',110,36,24)]:
  n=part+s;i=names.index(n);t=idx[n]-b[i];t=t[t.max(1)<rows*cols]
  V=v[:,b[i]:b[i+1]].astype(float);y=V[0,t,1].mean(1);x=t[y>mid+1];z=t[y<mid-1]
  frames=[5,10,15,22,27,29,41,49,60,79,99,105,109,114]
  h=[hit(p[x],p[z])for p in V[frames]]
  labels,w,ref=bones[n];w=np.array(w);ref=np.array(ref);m=np.abs(ref[:,1]-mid);arm=part=='arm'
  a,b1,c=[A[:,J.index('J_'+k+s),3,:3]for k in (['shoulder','elbow','wrist'] if arm else ['hip','knee','ankle'])]
  axis=c-a;span=np.linalg.norm(axis,axis=1);axis/=span[:,None]
  M=A[:,J.index('J_'+('elbowCushion' if arm else 'kneeCushion')+s)]
  middle=np.c_[ref,np.ones(len(ref))]@(np.linalg.inv(M[0])@M)[:,:,:3]
  E=np.unique(np.sort(np.vstack([t[:,[k,(k+1)%3]]for k in range(3)]),1),axis=0)
  def stretch(P):return np.linalg.norm(P[:,E[:,1]]-P[:,E[:,0]],axis=2)
  for amp in ([.53] if arm else [.31]):
   F=A[:,[J.index('J_'+k) for k in labels]]
   X=np.einsum('vj,tkjc->tvkc',np.c_[ref,np.ones(len(ref))],(np.linalg.inv(F[0])@F)[:,:,:,:3])
   V=np.einsum('tvkc,vk->tvc',X,np.maximum(0,1-abs(w[:,None]-np.arange(len(labels)))))
   side=np.clip((ref[:,2]*(1 if arm else -1)+4)/7,0,1)
   m2=(ref-b1[0])@axis[0]
   L=25 if arm else 22
   ww=side*amp*np.clip(1-(m2/L)**2,0,1)**2
   base=stretch(V[:1])[0];u0,u1=E.T;times=np.array(frames+[4,9,115,116])
   k=np.arange(len(w))
   def posed(g,times):
    seg=np.clip(g.astype(int),0,3);Y=X[times]
    p=Y[:,k,seg];dp=Y[:,k,seg+1]-p
    return p+dp*(g-seg)[None,:,None],dp
   target=w+(1-w)*ww
   def cost(g):
    Q,delta=posed(g,times);Dq=Q[:,u0]-Q[:,u1]
    length=np.linalg.norm(Dq,axis=2);err=length/base-1
    exceed=np.maximum(err-.30,0)+np.minimum(err+.43,0)
    grad=((4*exceed**3+.0004*err)/(length*base))[:,:,None]*Dq
    z0=(grad*delta[:,u0]).sum((0,2));z1=(grad*delta[:,u1]).sum((0,2))
    return (exceed**4+.0002*err*err).sum()+.19*((g-target)**2).sum(),np.bincount(u0,z0,len(g))-np.bincount(u1,z1,len(g))+.38*(g-target)
   g=w
   for step in range(0):
    g=minimize(cost,g,jac=True,method='L-BFGS-B',bounds=list(zip(np.minimum(target,w),np.maximum(target,w))),options={'maxiter':120}).x
    res=posed(g,slice(None))[0];r=stretch(res);r/=r[0].copy()
    times=np.unique(np.r_[times,np.argsort(r.max(1))[-4:],np.argsort(r.min(1))[:4]])
   res=posed(g,slice(None))[0];r=stretch(res);r/=r[0].copy()
   if arm:
    for cm in [3.5,4,4.5,5,5.5]:
     tx=np.clip((34-span)/16,0,1)
     shift=cm*tx[:,None,None]*axis[:,None,:]*np.maximum(0,1-abs(g-2))[None,:,None]
     rr=stretch(res+shift);rr/=rr[0].copy()
     print(n,cm,[(i+1,hit(p[x],p[z]))for i,p in enumerate(res+shift) if tx[i]>0 and hit(p[x],p[z])],rr.max(),rr.min())
   hits=[hit(p[x],p[z])for p in res]
   out[n]=g.tolist()
   print(n,amp,sum(hits),max(hits),round(r.max(),2),round(r.min(),2),[j+1 for j,u in enumerate(hits) if u],flush=True)



