import pathlib as p,numpy as np,sys,json,collections,hashlib
T=p.Path(sys.argv[1]);A=p.Path('ArtSource/HarborV3/Animation')
results={}
for n in range(6,12):
 R=next(A.parent.glob('Rigging/%02d_*'%n))
 s=json.loads((R/'skeleton.json').read_bytes())
 hashes={};j=list(s)
 for which in ['r4','rec5']:
  wd=T/(which+'-'+str(n))
  rows=json.loads((wd/'clips.json').read_bytes())['rows']
  w=np.load(wd/'world.npy')
  for r in rows:
   a=r['start']-1;b=a+r['total']+1
   seg=w[a:b]
   result={};results[r['key']]=result
   f=hashlib.sha256(seg.round(3).tobytes()).hexdigest()
   assert f not in hashes,(r['key'],hashes.get(f))
   hashes[f]=r['key']
   result.update(peak=float(np.linalg.norm(np.diff(seg,axis=0),axis=2).max()),end=float(np.linalg.norm(seg[0]-seg[-1],axis=1).max()),poseRange=float(np.ptp(seg,axis=0).max()))
   for side in ('L','R'):
    for limb,bones in [('leg',['hip','knee','ankle']),('arm',['shoulder','elbow','wrist'])]:
     x,y,z=[seg[:,j.index(k+'_'+side)] for k in bones]
     ext=np.linalg.norm(x-z,axis=-1)/(np.linalg.norm(x-y,axis=-1)+np.linalg.norm(y-z,axis=-1))
     result[limb+side]=[round(float(ext[t-1]),3) for t in r['at']]
   result['bone']=j[np.unravel_index(np.argmax(np.linalg.norm(np.diff(seg,axis=0),axis=2)),(len(seg)-1,len(j)))[1]]
 rr=[(r['peak'],k) for k,r in results.items() if k.startswith(R.name) and 'V' not in k]
 print(n,'max',[(round(v,1),k) for v,k in sorted(rr,reverse=True)[:5]])
(T/'range5.json').write_text(json.dumps(results),encoding='utf8')

