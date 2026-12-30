from skin import *
from pathlib import Path
import hashlib,re,zipfile
old=D.parent/'Rig14'
z=np.load(old/'keys.npz')
p0=z['pos'][:,[z['names'].tolist().index(k)for k in names]]
limbs=[k+s for s in ('_L','_R')for k in ('elbow','wrist','knee','ankle')]
idx=[names.index(k)for k in limbs];j=names.index('pelvis')
distance=np.linalg.norm(pos[:,idx]-pos[:,j,None]-p0[:,idx]+p0[:,j,None],axis=-1)
assert np.array_equal(np.load(D/'sculpt.npy'),np.load(old/'sculpt.npy'))
assert len(rows)==197
prior=json.load(open(old/'clips.json',encoding='utf-8-sig'))['rows']
assert [(r['id'],r['start'],r['total'])for r in rows]==[(r['id'],r['start'],r['total'])for r in prior]
with open(D/'Change197.csv','w',encoding='utf-8-sig',newline='')as f:
 out=csv.writer(f);out.writerow(['编号','招名','总帧','骨盆对齐后四肢最大位移差_cm','关节','最大差异帧','最大差异前后均按原60fps帧号配对']+[k+'_peak_cm'for k in limbs])
 for r in rows:
  a=distance[r['start']:r['start']+r['total']]
  t,b=np.unravel_index(a.argmax(),a.shape);assert a[t,b]>.1
  out.writerow([r['id'],r['name'],r['total'],round(a[t,b],4),limbs[b],t+1,'14 → 15',*np.round(a.max(0),4)])
for path in [D,D.parent]:
 page=(path/'UnityReview.html').read_text(encoding='utf-8')
 links=set(re.findall('(?:poster|src|href)="([^"]+)"',page))
 assert all((path/f).is_file() for f in links)and page.count('<article>')==197
for stem in ['Maya','Unity','Review']:
 with zipfile.ZipFile(D/('AShan_Rebuild15_'+stem+'.zip'))as zf:
  sums=json.loads(zf.read('SHA256.json'))
  assert all(hashlib.sha256(zf.read(k)).hexdigest()==h for k,h in sums.items())
  if stem=='Unity':
   for k,h in sums.items():
    if k.startswith('Assets/'):assert hashlib.sha256((D.parents[4]/k).read_bytes()).hexdigest()==h,k
  print(stem,len(sums))
print('checked',len(rows),'links',len(links))
