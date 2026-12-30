from skin import *
import ctypes as ct
exec((D/'refine.py').read_text(encoding='utf8').split('json.dump(weights')[0])
original=weights
opt=json.load(open(D/'weights_opt.json'))
lib=ct.CDLL(str(D/'check.dll'))
def test(k):
 s=part(k);js,w=original[k];w=np.array(w)
 f=tri[(tri[:,0]>=s.start)&(tri[:,0]<s.stop)]-s.start
 poses=np.arange(len(pos))
 h=np.array([names.index(x) for x in js])
 for alpha in ([1] if k.startswith('arm') else [.85,.66,.48,.32,.22,.12,0]):
  a=w*(1-alpha)+np.array(opt[k][1])*alpha
  ix=np.argsort(-a,axis=1)[:,:2]
  args=[np.ascontiguousarray(x,dtype=d) for x,d in zip([v[s],P,h[ix],a.max(1),mat,pos,f,np.zeros(len(f)),[0]],'ddidddiii')]
  out=np.zeros((len(pos),5))
  lib.check(len(pos),len(P),len(a),len(f),1,0,*[ct.c_void_p(x.ctypes.data) for x in args+[out]])
  print(k,alpha,out[:,0].min(),out[:,1].max(),out[:,2].max(),flush=True)
  if out[:,2].max()==0:break
 original[k]=[js,a.tolist()]
for k in ['arm_L','arm_R','trousers_L','trousers_R','pants_seat','jacket','zip_edge_L','zip_edge_R']:test(k)
json.dump(original,open(D/'weights.json','w'))
