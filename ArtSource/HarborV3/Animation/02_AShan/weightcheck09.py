from skin import *
import re,zipfile,hashlib
from scipy.spatial import cKDTree
root=D.parents[3];stage=root/'Assets/New_Model/HarborV3/02_AShan'
def patch(folder,n):
 path=folder/(n+'_Runtime.asset')
 x=path.read_text(encoding='utf8');prefab=(folder/(n+'.prefab')).read_text(encoding='utf8')
 transforms=dict(re.findall(r'm_Component:\s+- component: \{fileID: (\d+)\}\s+m_Layer: \d+\s+m_Name: J_(\w+)',prefab))
 ids=re.findall(r'- \{fileID: (\d+)\}',prefab.split('m_Bones:')[1])[:70]
 js=[transforms[i] for i in ids]
 stream=re.search(r'_typelessdata: (.*)',x)
 raw=bytearray.fromhex(stream[1])
 coords=np.frombuffer(raw,np.float32,count=405710).reshape(-1,10)[:,:3]*[-100,100,100]
 uvw=np.frombuffer(raw,np.float32,offset=len(raw)-40571*32).reshape(-1,8)
 idx=uvw[:,4:].view(np.int32)
 prev=json.load(open(D/'Round08Weights.json'))
 for k,start,count in csv.reader(open(D/'Ranges.csv')):
  k=k[4:]
  if k not in ['trousers_L','trousers_R']:continue
  start=int(start);count=int(count);s=part(k);dist,ix=cKDTree(v[s]).query(coords[start:start+count])
  assert dist.max()<.0001
  inf,w=weights[k];old=np.array(prev[k][1]);w=np.array(w);changed=np.flatnonzero(np.any(old[ix]!=w[ix],axis=1))
  for j in changed:
   a=j+start
   for t in range(2):
    b=inf.index(js[idx[a,t]])
    assert abs(uvw[a,t]-old[ix[j],b])<.00001
    uvw[a,t]=w[ix[j],b]
  print(k,len(changed))
 assert np.max(abs(uvw[:,:4].sum(1)-1))<.0001
 return path,(x[:stream.start(1)]+raw.hex()+x[stream.end(1):]).encode()
moves=stage/'Moves02'
files=dict([patch(stage,'02_AShan'),patch(moves,'AShan')])
for file,target in [('Skin.fbx',stage/'02_AShan.fbx'),('Skin.fbx',moves/'AShan.fbx'),('Motion.fbx',moves/'Motion.fbx'),('Stress08.fbx',stage/'02_AShan_Motion.fbx')]:files[target]=(D/file).read_bytes()
with zipfile.ZipFile(D/'Weights09Check.zip','w',zipfile.ZIP_DEFLATED) as z:
 for path,data in files.items():z.writestr(path.relative_to(root).as_posix(),data)
code=(D/'packagecheck.py').read_text().replace("AShan_Joint05_Unity.zip","Weights09Check.zip").replace('JointPackageCheck.csv','Weights09Check.csv')
with zipfile.ZipFile(D/'Weights09Check.zip','a',zipfile.ZIP_DEFLATED) as z:z.write(moves/'AShan.prefab',(moves/'AShan.prefab').relative_to(root).as_posix())
exec(code)
