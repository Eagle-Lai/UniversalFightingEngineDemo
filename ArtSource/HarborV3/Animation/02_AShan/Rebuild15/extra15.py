from skin import *
import re
from scipy.spatial import cKDTree
asset=D.parents[4]/'Assets/New_Model/HarborV3/02_AShan/Moves02/AShan_Runtime.asset'
x=asset.read_bytes()
raw=bytes.fromhex(re.search(b'_typelessdata: ([a-f0-9]+)',x)[1].decode())
u=np.frombuffer(raw,np.float32,count=405710).reshape(-1,10)[:,:3]*[-100,100,100]
if len(u)!=40571:raise ValueError()
rev=np.empty(len(v),int);ix=np.empty(len(u),int)
for k,start,count in csv.reader(open(D/'Ranges.csv')):
 s=part(k[4:]);a=int(start);h=a+int(count)
 dist,ix[a:h]=cKDTree(v[s]).query(u[a:h]);ix[a:h]+=s.start
 dst,rev[s]=cKDTree(u[a:h]).query(v[s]);rev[s]+=a
 assert max(dist.max(),dst.max())<.001,(k,dist.max(),dst.max())

print("Unity rest verified",np.max(np.linalg.norm(u-v[ix],axis=1)),flush=True)
np.save(D/'rev.npy',rev)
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
pairs=[]
for s,t in [('_L','_R'),('_R','_L')]:
 for k in ('index','little','middle','thumb','ringFinger'):
  for b0 in ['hood','face','jacket','pouch','pocket','collar','hood_lining','zipper','pouch_zip','goggle_frame_L','goggle_frame_R','arm'+t+'up','arm'+t+'mid','arm'+t+'low','glove'+t,'cuff'+t,'lamp_case'+t,'trousers_Lup','trousers_Rup','trousers_Llow','trousers_Rlow']:
   pairs.append((k+s,b0))
 for a0 in ('arm'+s+'mid','arm'+s+'low'):
  for b0 in ['strap_0','strap_1','hood_welt','collar_lip','pull_L','pull_R','zip_edge_L','zip_edge_R','armhole'+t,'lamp_case'+t,'cuff'+t,'arm'+t+'mid']:
   pairs.append((a0,b0))
pairs=list(dict.fromkeys(pairs))
labels=[k+'.'+m for k in keys for m in ['min','max','reverse','area']]+[a+'/'+b for a,b in pairs]+['floor']
out=np.zeros((len(pos),len(labels)))
seen=[]
for csvfile in sorted(L.glob('play*.csv')):
 start=int(csvfile.stem[4:]);batch=list(csv.reader(open(csvfile,encoding='utf-8-sig')))
 points=np.memmap(D.parents[4]/('Temp/AShanRebuild15Full%d.bin'%start),dtype='f',mode='r').reshape(-1,len(u),3)
 fid=[]
 for j,line in enumerate(batch):
  r=rows[start+j];assert line[0]==r['id'];seen.append(start+j)
  fid.extend(range(r['start'],r['start']+r['total']))
 assert len(points)==len(fid)
 args=[np.ascontiguousarray(a,dtype=d) for a,d in zip([v,rev,idx,w,mat[fid],points,tri,group,[[keys.index(a),keys.index(b)]for a,b in pairs]],'diiddfiii')]
 res=np.zeros((len(fid),len(labels)))
 ct.CDLL(str(D/'unitycheck.dll')).check(len(fid),len(P),len(v),len(tri),len(keys),len(pairs),*[ct.c_void_p(x.ctypes.data) for x in args+[res]])
 out[fid]=res
 print('batch',start,len(fid),len(pairs),flush=True)
assert sorted(seen)==list(range(197))
for r in rows:
 h=r['start']+r['total'];out[h:h+3]=out[h-1]
out[0]=out[1]
sys.argv=['','Extra14']
exec(code[code.index('np.savez_compressed'):])
