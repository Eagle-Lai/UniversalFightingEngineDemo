from skin import *
import re
from scipy.spatial import cKDTree
asset=D.parents[4]/'Assets/New_Model/HarborV3/02_AShan/02_AShan_Runtime.asset'
x=asset.read_bytes()
raw=bytes.fromhex(re.search(b'_typelessdata: ([a-f0-9]+)',x)[1].decode())
u=np.frombuffer(raw,np.float32,count=405710).reshape(-1,10)[:,:3]*[-100,100,100]
if len(u)!=40571:raise ValueError()
rev=np.empty(len(v),int);ix=np.empty(len(u),int)
for k,start,count in csv.reader(open(D/'StressRanges.csv')):
 s=part(k[4:]);a=int(start);h=a+int(count)
 dist,ix[a:h]=cKDTree(v[s]).query(u[a:h]);ix[a:h]+=s.start
 dst,rev[s]=cKDTree(u[a:h]).query(v[s]);rev[s]+=a
 assert max(dist.max(),dst.max())<.001,(k,dist.max(),dst.max())

print("Unity rest verified",np.max(np.linalg.norm(u-v[ix],axis=1)),flush=True)
np.save(D/'revStress.npy',rev)
if '--rest' in sys.argv:sys.exit()
import ctypes as ct
L=D/'JointPlay'
code=(D/'audit.py').read_text()
exec(code[code.index('W=np.zeros'):code.index('args=[')])
for s in ['_L','_R']:
 opp='_L' if s=='_R' else '_R'
 for a in ['arm'+s+'low','glove'+s,'cuff'+s,'lamp_case'+s]:
  pairs.extend((a,b) for b in ['trousers_Llow','trousers_Rlow','pocket','zipper','collar','hood_lining','arm'+opp+'up','arm'+opp+'low','lamp_glass'+opp,'pouch_zip','amber_lens'+s,'goggle_frame'+opp])
 for a in ['sneaker','sole','laces']:
  pairs.extend((a+s,b+opp) for b in ['sock','trousers','sneaker','laces'] if b!='trousers')
 pairs.extend([('arm'+s+'low','armhole'+s),('pouch','trousers'+s+'low'),('arm'+s+'low','shoulder_cap'+s),('trousers'+s+'low','trousers'+opp+'up')])
pairs=list(dict.fromkeys(pairs))
labels=[k+'.'+m for k in keys for m in ['min','max','reverse','area']]+[a+'/'+b for a,b in pairs]+['floor']
out=np.zeros((len(pos),len(labels)))
bind=np.load(D/'Stress08.npz')
stress=bind['matrices'].reshape(121,len(names),4,4)
mat=stress[:,:,:3,:3].transpose(0,1,3,2)
points=np.memmap(D.parents[4]/'Temp/AShanRebuild15Stress.bin',dtype='f',mode='r').reshape(121,len(u),3)
err=np.linalg.norm(points*[-100,100,100]-bind['points'][:,ix],axis=-1)
args=[np.ascontiguousarray(a,dtype=d) for a,d in zip([v,rev,idx,w,mat,points,tri,group,[[keys.index(a),keys.index(b)]for a,b in pairs]],'diiddfiii')]
res=np.zeros((121,len(labels)))
ct.CDLL(str(D/'unitycheck.dll')).check(121,len(P),len(v),len(tri),len(keys),len(pairs),*[ct.c_void_p(x.ctypes.data) for x in args+[res]])
with open(D/'UnityStress.csv','w',newline='',encoding='utf-8-sig') as file:
 wri=csv.writer(file);wri.writerow(['frame','surfaceCm','floorCm','min','max','reverse','contacts'])
 for i,s in enumerate(res):
  wri.writerow([i+1,err[i].max(),s[-1],s[:len(keys)*4:4].min(),s[1:len(keys)*4:4].max(),s[2:len(keys)*4:4].sum(),','.join(labels[h]for h in range(len(keys)*4,len(labels)-1)if s[h])])
print('stress',err.max(),'floor',res[:,-1].min(),'flip',res[:,2:len(keys)*4:4].sum(),'contacts',res[:,len(keys)*4:-1].sum())
