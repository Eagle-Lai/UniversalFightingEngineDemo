from skin import *
import zipfile,re,hashlib
from scipy.spatial import cKDTree
root=D.parents[3];stage=root/'Assets/New_Model/HarborV3/02_AShan';unity=stage/'Moves02'
asset=unity/'AShan_Runtime.asset'
def normalize(x):return x/np.maximum(np.linalg.norm(x,axis=1)[:,None],1e-10)
def patch():
 x=asset.read_bytes()
 data=re.search(b'_typelessdata: ([a-f0-9]+)',x)
 raw=bytearray.fromhex(data[1].decode())
 assert len(raw)==3245696
 m=np.frombuffer(raw,np.float32,count=405710).reshape(-1,10)
 idx=np.frombuffer(bytes.fromhex(re.search(b'm_IndexBuffer: ([a-f0-9]+)',x)[1].decode()),np.uint16).reshape(-1,3)
 assert len(idx)==66382
 for k,start,count in csv.reader(open(D/'Ranges.csv')):
  if k[4:] not in ['arm_R','arm_L','trousers_R','trousers_L']:continue
  s=part(k[4:]);start=int(start);count=int(count);u=m[start:start+count]
  dist,ix=cKDTree(bind['points'][0][s]).query(u[:,:3]*[-100,100,100])
  assert dist.max()<.00003 and len(np.unique(ix))==len(v[s])
  f=idx[(idx[:,0]>=start)&(idx[:,0]<start+count)].astype(int)-start
  assert f.min()>=0 and f.max()<count
  before=u[:,:3].copy().astype(float)
  after=v[s][ix]*[-.01,.01,.01]
  # Calculate local differential on the original surface and transport the normal/tangent frame. 
  def field(p):
   a,b0,c=p[f].transpose(1,0,2)
   e=b0-a;h=c-a;normal=np.cross(e,h);weight=np.linalg.norm(normal,axis=1)
   return np.stack([e,h,normalize(normal)*np.sqrt(weight)[:,None]],axis=2),weight
  q,w=field(before);g,_=field(after);j=g@np.linalg.inv(q)
  acc=np.zeros((len(v[s]),3,3))
  for h in f.T:np.add.at(acc,ix[h],j*w[:,None,None])
  grad=acc[ix];assert np.all(np.linalg.det(grad)>0)
  n=normalize(np.einsum('nji,nj->ni',np.linalg.inv(grad),u[:,3:6]))
  tangent=np.einsum('nij,nj->ni',grad,u[:,6:9]);tan=normalize(tangent-(tangent*n).sum(1)[:,None]*n)
  u[:,:3]=after;u[:,3:6]=n;u[:,6:9]=tan
  assert np.all(np.isfinite(u)) and abs((n*tan).sum(1)).max()<1e-5
  print(k,count,'max deviation cm',np.linalg.norm(u[:,:3]-after,axis=1).max()*100)
 return x[:data.start(1)]+raw.hex().encode()+x[data.end(1):]
manual='--installed' not in sys.argv
replace={asset:patch(),unity/'AShan.fbx':(D/'Skin.fbx').read_bytes(),unity/'Motion.fbx':(D/'Motion.fbx').read_bytes()} if manual else {}
files=[stage.with_suffix('.meta'),unity.with_suffix('.meta'),*unity.rglob('*')]
for k in ['02_AShan.mat','AShanReview.shader','02_AShan_BaseColor.png','02_AShan_Normal.png','02_AShan_ORM.png','02_AShan_Lights.png']:
 files.extend([stage/k,stage/(k+'.meta')])
hashes={}
with zipfile.ZipFile(D/'AShan_Joint05_Unity.zip','w',zipfile.ZIP_DEFLATED,compresslevel=5) as z:
 for p in files:
  if p.is_dir():continue
  path=p.relative_to(root).as_posix();raw=replace[p] if p in replace else p.read_bytes()
  z.writestr(path,raw);hashes[path]=hashlib.sha256(raw).hexdigest()
 z.writestr('SHA256.json',json.dumps(hashes,indent=1))
 z.writestr('使用说明.txt',('待编辑器复验。此包合并网格根据原 Unity 顶点和新 Maya 形体离线更新，保留 UV、骨骼、权重，重新计算局部法线和切线。' if manual else '源自主工程已重新导入的 Moves02。')+'\n包含 02_AShan/Moves02 及其贴图、材质、着色器依赖。路径相对项目根目录。合并前保留现有项目更改并核对同名文件和 GUID。Unity 2022.3.62f2c1 打开 AShanMotion.unity 进入 Play。仅供独立动作审查，不替换正式 Ellen。')
with zipfile.ZipFile(D/'AShan_Joint05_Unity.zip') as z:
 for path,sha in hashes.items():assert hashlib.sha256(z.read(path)).hexdigest()==sha
 print(len(hashes),'verified')
