from skin import *
from scipy.ndimage import gaussian_filter1d
stress=sys.argv[1]=='StressTest'
if stress:
 st=np.load(D/'StressKeys08.npz');pos=st['pos'];mat=st['mat'];rows=[]
exec((D/'extended.py').read_text(encoding='utf8').split('out=np.zeros')[0].replace('from skin import *',''))
data=st['rows'] if stress else Z['data'];lib=ct.CDLL(str(D/'check.dll'))
def test(t,points):
 aa=args.copy();aa[4]=np.ascontiguousarray(mat[t]);aa[5]=np.ascontiguousarray(points)
 out=np.zeros((len(t),len(labels)))
 lib.check(len(t),len(P),len(v),len(tri),len(keys),len(pairs),*[ct.c_void_p(x.ctypes.data) for x in aa+[out]])
 return out
bag=[names.index(k) for k in ('pouch','zip_L','zip_R')];sp=names.index('spine')
def cost(out):return out[:,[i for i,k in enumerate(labels) if ('pouch' in k or 'pocket' in k) and '/' in k]].sum(1)
metrics=np.load(D/(sys.argv[1]+'.npz'))['metrics']
# Search for short, curved, local translations and bake them onto pouch.
shift=np.zeros_like(pos[:,0]);bad=np.flatnonzero(cost(metrics)>0)
for iteration in range(6):
 if len(bad)==0:break
 delta=np.zeros_like(shift)
 for x,y,z in [(0,.3,0),(0,.55,0),(0,0,.4),(.4,0,0),(-.4,0,0),(0,-.4,0),(0,1,0),(0,1,1),(0,2,0),(0,2,1),(0,3,1),(0,4,1),(0,5,1),(0,6,2),(2,4,1),(-2,4,1),(0,8,2),(0,9,3),(4,5,1),(-4,5,1),(0,-1,1),(0,-3,2),(0,0,3),(0,10,5),(0,12,4),(0,12,7),(-5,7,3),(6,6,3),(0,15,6)]:
  ix=bad[~delta[bad].any(1)]
  if not len(ix):break
  cand=pos[ix].copy();d=mat[ix,sp]@np.array([x,y,z]);cand[:,bag]+=d[:,None,:]
  mask=cost(test(ix,cand))==0;delta[ix[mask]]=d[mask]
 mask=np.flatnonzero(delta.any(1));change=delta.copy()
 for t in mask:
  for j in range(max(0,t-4),min(t+5,len(pos))):
   q=delta[t]*np.cos((t-j)*.314)**2
   if np.linalg.norm(q)>np.linalg.norm(change[j]):change[j]=q
 change=change*1.17
 for r in rows:
  f=r['start'];change[f+r['total']:f+r['total']+3]=change[f+r['total']-1]
 shift+=change;pos[:,bag]+=change[:,None,:]
 ix=np.unique(np.r_[bad,np.flatnonzero(change.any(1))]);metrics[ix]=test(ix,pos[ix]);bad=ix[cost(metrics[ix])>0]
 print(iteration,len(bad),np.linalg.norm(shift,axis=1).max(),flush=True)
data[:,bag[0],:3]+=np.einsum('nji,nj->ni',mat[:,sp],shift)
dy=np.where(metrics[:,-1]<-.001,-metrics[:,-1]+.004,0)
if not stress:
 from score15 import build
 overall=build();fall=overall[:,10]
 dy-=np.maximum(0,metrics[:,-1])*fall**4
pos[:,:,1]+=dy[:,None];data[:,0,1]+=dy
for r in rows:
 f=r['start'];e=f+r['total']
 for z in (data,pos,mat):
  z[e:e+2]=z[e-1];z[f-1]=z[f]
if stress:np.savez(D/'StressKeys08.npz',rows=data,mat=mat,pos=pos,joints=st['joints'])
else:np.savez(D/'keys.npz',names=names,data=data,pos=pos,mat=mat)
print('clear',bad)
