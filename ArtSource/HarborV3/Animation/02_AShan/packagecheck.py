from skin import *
from scipy.spatial import cKDTree
import re,zipfile
with zipfile.ZipFile(D/'AShan_Joint05_Unity.zip') as z:
 def read(k):return z.read('Assets/New_Model/HarborV3/02_AShan/Moves02/'+k).decode()
 x=read('AShan_Runtime.asset');prefab=read('AShan.prefab')
 for k,p in [('AShan.fbx','Skin.fbx'),('Motion.fbx','Motion.fbx')]:assert z.read('Assets/New_Model/HarborV3/02_AShan/Moves02/'+k)==(D/p).read_bytes()
transforms=dict(re.findall(r'm_Component:\s+- component: \{fileID: (\d+)\}\s+m_Layer: \d+\s+m_Name: J_(\w+)',prefab))
ids=re.findall(r'- \{fileID: (\d+)\}',prefab.split('m_Bones:')[1])[:70]
js=np.array([names.index(transforms[i]) for i in ids])
bb=np.array(re.findall(r'e[0-3][0-3]: ([-+e.\d]+)',x.split('m_BindPose:')[1])[:70*16],float).reshape(70,4,4)
raw=bytes.fromhex(re.search(r'_typelessdata: (.*)',x)[1])
u=np.frombuffer(raw,np.float32,count=405710).reshape(-1,10)
coords=u[:,:3]*[-100,100,100]
w=np.frombuffer(raw[-40571*32:],np.float32).reshape(-1,8)
assert np.max(abs(w[:,:4].sum(1)-1))<.0001 and w[:,2:4].max()==0
idx=w[:,4:6].copy().view(np.int32);offset=bb[:,:3,3]*[-100,100,100]
mapping=np.zeros(len(coords),int);keep=[]
for k,start,count in csv.reader(open(D/'Ranges.csv')):
 start=int(start);count=int(count);s=part(k[4:]);dist,ix=cKDTree(v[s]).query(coords[start:start+count]);mapping[start:start+count]=ix+s.start
 if k[4:] in ['arm_L','arm_R','trousers_L','trousers_R']:keep.extend(range(start,start+count))
keep=np.array(keep)
ma=np.memmap(D/'MayaMesh.bin',dtype='f',mode='r').reshape(len(rows),-1,3)
with open(D/'JointPackageCheck.csv','w',newline='',encoding='utf-8-sig') as f:
 writer=csv.writer(f);writer.writerow(['id','frame','vertexCount','maxCm']);allerr=[]
 for n,r in enumerate(rows):
  h=max(1,r['first']);t=r['start']+h-1;out=0
  for j in range(2):
   index=idx[keep,j];q=js[index];out=out+(np.einsum('nij,nj->ni',mat[t,q],coords[keep]+offset[index])+pos[t,q])*w[keep,j,None]
  err=np.linalg.norm(out-ma[n,mapping[keep]],axis=1);allerr.append(err.max());writer.writerow([r['id'],h,len(keep),err.max()])
 print(len(keep),len(rows),max(allerr),len(js),np.abs(offset+P[js]).max())
