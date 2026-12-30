from skin import *
import ctypes as ct
exec((D/'extended.py').read_text().split('out=np.zeros')[0])
stress=np.load(D/'StressKeys.npz')
m=stress['matrices'].reshape(121,len(names),4,4);pos=m[:,:,3,:3].copy();mat=m[:,:,:3,:3].transpose(0,1,3,2);data=stress['rows']
lib=ct.CDLL(str(D/'check.dll'))
def test(t,points):
 aa=args.copy();aa[4]=np.ascontiguousarray(mat[t]);aa[5]=np.ascontiguousarray(points)
 out=np.zeros((len(t),len(labels)))
 lib.check(len(t),len(P),len(v),len(tri),len(keys),len(pairs),*[ct.c_void_p(x.ctypes.data) for x in aa+[out]])
 return out
bag=[names.index(k) for k in ('pouch','zip_L','zip_R')];sp=names.index('spine')
def cost(out):return out[:,[i for i,k in enumerate(labels) if ('pouch' in k or 'pocket' in k) and '/' in k]].sum(1)
shift=np.zeros_like(pos[:,0])
for z in [0.65,1,1.5,2,2.5,3,3.5,4]:
 p=pos.copy();p[:,bag]+=mat[:,sp,None,:,2]*z
 bad=np.flatnonzero(cost(test(np.arange(121),p)))
 print(z,len(bad))
 if len(bad)<24:break
pos=p;shift+=mat[:,sp,:,2]*z
for epoch in range(4):
 change=np.zeros_like(shift)
 for x in [0,-1,1,-2,-3,2,-4,3,-5]:
  for y,z in [(-1,0),(-2,0),(-3,0),(-4,.5),(-5,.5),(1,0),(-6,1),(-7,1),(-8,2),(2,1)]:
   ix=bad[~change[bad].any(1)]
   if len(ix)==0:break
   cand=pos[ix].copy();d=mat[ix,sp]@np.array([x,y,z]);cand[:,bag]+=d[:,None,:]
   mask=cost(test(ix,cand))==0;change[ix[mask]]=d[mask]*1.01
 for t in np.where(change.any(1))[0]:
  for j in range(max(0,t-4),min(t+5,len(pos))):
   q=change[t]*np.cos((t-j)*.314)**2
   if np.linalg.norm(q)>np.linalg.norm(change[j]):change[j]=q
 pos[:,bag]+=change[:,None,:];shift+=change
 bad=np.flatnonzero(cost(test(np.arange(len(pos)),pos)));print('remaining',bad,np.linalg.norm(shift,axis=1).max())
 if not len(bad):break
m[:,:,3,:3]=pos;data[:,bag[0],:3]+=np.einsum('nji,nj->ni',mat[:,sp],shift)
if len(bad)==0:np.savez(D/'StressKeys08.npz',matrices=m.reshape(121,len(names),16),rows=data,names=stress['names'],joints=stress['joints'])
