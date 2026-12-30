from skin18 import *
import ctypes as ct
exec((D/'extended.py').read_text().split('out=np.zeros')[0])
unity='--play' in sys.argv
stress='--stress' in sys.argv
if stress:
 z=np.load(D/'StressKeys08.npz');mat=z['mat'];pos=z['pos']
keys=[];group[:]=-1;pairs=[];tag=[]
for k in ['arm_L','arm_R','trousers_L','trousers_R']:
 s=part(k);ids=np.where((tri[:,0]>=s.start)&(tri[:,0]<s.stop))[0];grp=[]
 if k.startswith('trousers'):ids=ids[(tri[ids].max(1)<s.start+1176)|(tri[ids].max(1)>=s.start+1388)]
 for h in np.array_split(ids,36):
  grp.append(len(keys));group[h]=len(keys);keys.append(k)
 for j,g in enumerate(grp):
  for l in grp[j:]:pairs.append([g,l]);tag.append(k)
tri0=tri[group>=0];group=group[group>=0]
out=np.zeros((len(pos),len(keys)*4+len(pairs)+1))
if unity:
 from scipy.spatial import cKDTree
 rev=np.load(D/('revStress.npy' if stress else 'rev.npy'));lib=ct.CDLL(str(D/'unitycheck18.dll'))
else:lib=ct.CDLL(str(D/'check18.dll'))
def run(ids,points):
 arr=[v,rev if unity else P,idx,w,mat[ids],points,tri0,group,pairs]
 args=[np.ascontiguousarray(a,dtype=d) for a,d in zip(arr,'diiddfiii' if unity else 'ddidddiii')]
 batch=np.zeros((len(ids),out.shape[1]))
 lib.check(len(ids),len(P),len(v),len(tri0),len(keys),len(pairs),*[ct.c_void_p(x.ctypes.data) for x in args+[batch]])
 out[ids]=batch
if not unity:run(np.arange(len(pos)),pos)
elif stress:run(np.arange(len(pos)),np.memmap(D.parents[4]/'Temp/AShanHinge16Stress.bin',dtype='f',mode='r').reshape(121,40571,3))
else:
 for file in sorted((D/'JointPlay').glob('play*.csv')):
  n=int(file.stem[4:]);ids=[]
  for j,row in enumerate(csv.reader(open(file,encoding='utf-8-sig'))):
   r=rows[n+j];assert r['id']==row[0]
   ids.extend(range(r['start'],r['start']+r['total']))
  run(ids,np.memmap(D.parents[4]/('Temp/AShanHinge16Full%d.bin'%n),dtype='f',mode='r').reshape(len(ids),40571,3))
h=out[:,4*len(keys):-1].reshape(len(pos),4,-1).sum(2)
file=('Unity' if unity else 'Maya')+('Stress' if stress else 'Clips')+'Self.csv'
with open(D/file,'w',encoding='utf-8-sig',newline='') as f:
 wri=csv.writer(f);wri.writerow(['id','frame','arm_L','arm_R','trousers_L','trousers_R'])
 for r in ([dict(id='stress',total=121,start=0)] if stress else rows):
  for i,a in enumerate(h[r['start']:r['start']+r['total']]):wri.writerow([r['id'],i+1,*a.astype(int)])
print(file,np.count_nonzero(h,0),h.max(0))

