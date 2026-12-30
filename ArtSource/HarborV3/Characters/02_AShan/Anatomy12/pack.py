from shape import *
import hashlib,zipfile,shutil
def hashof(f):return hashlib.sha256(f.read_bytes()).hexdigest()
assert all(hashof(M/k)==hashof(H/'Before'/k) for k in ['02_AShan.ma','02_AShan.fbx','validation.json'])
report=json.load(open(H/'validation.json'))
for k in ['MA','FBX']:
 assert hashof(H/('02_AShan.'+k.lower()))==report[k]['sha256']
 assert report[k]['curves']==report[k]['joints']==report[k]['skin']==0
 for p in report[k]['textures']:assert (M/p).exists() and '/' not in p and chr(92) not in p
r=json.load(open(H/'Readma.json'))
assert sum(k['changed'] for k in r.values() if isinstance(k,dict))==7325
assert not any((k['selfhits'] or k['flat']) if isinstance(k,dict) else k for k in r.values())
assert np.max(abs(np.load(H/'Readma.npy')-np.load(H/'Readfbx.npy')))<1.e-5
out=H/'AShan_Static12.zip'
items=[H/k for k in '02_AShan.ma 02_AShan.fbx README.md Model.jpg Body.jpg Outline.png Arm.jpg ArmL.jpg Detail.jpg Hand.jpg HandL.jpg Knee.jpg Neutral12.html Viewer.png validation.json landmarks.json Readma.json'.split()]+sorted(M.glob('02_AShan_*.png'))
assert len(items)==21
hashes={p.name:hashof(p)for p in items}
with zipfile.ZipFile(out,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=6)as z:
 for p in items:z.write(p,'02_AShan/'+p.name)
 z.writestr('02_AShan/SHA256.json',json.dumps(hashes,indent=2))
qa=M.parents[3]/'Temp'/'AShanRest12Package'
with zipfile.ZipFile(out) as z:
 for k,h in hashes.items():
  assert hashlib.sha256(z.read('02_AShan/'+k)).hexdigest()==h
  if k.endswith(('.ma','.fbx','.png')):z.extract('02_AShan/'+k,qa)
print('verified',out.stat().st_size,len(items),qa)
