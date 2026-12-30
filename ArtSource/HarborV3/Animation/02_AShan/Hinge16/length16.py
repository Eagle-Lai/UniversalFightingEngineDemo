from skin import *
from PIL import Image, ImageFont, ImageDraw
import csv,json,math
def size(q):return np.linalg.norm(q,axis=-1)
bones=(D/'JointPlay'/'bones.txt').read_text(encoding='utf-8-sig').splitlines()
pts=np.concatenate([np.fromfile(D/f'JointPlay/joints{a}.bin','f').reshape(-1,len(bones),3)[:,[bones.index(k) for k in names]] for a in [0,4,55,103,148]])*[-100,100,100]
assert pts.shape==(7036,len(bones),3)
def lengths(p):
 v=[];deg=[]
 for s in ['_L','_R']:
  for chain in [('shoulder','elbow','wrist'),('hip','knee','ankle')]:
   ids=[names.index(k+s) for k in chain]
   a,e,b=p[:,ids].transpose(1,0,2)
   u=e-a;t=b-e
   deg.append(np.degrees(np.arccos(np.clip(np.sum(u*t,axis=-1)/(size(u)*size(t)),-1,1))))
   v.extend([abs(size(u)-size(P[ids[1]]-P[ids[0]])),abs(size(t)-size(P[ids[2]]-P[ids[1]]))])
 return np.array(v).T,np.array(deg).T
drift,angs=lengths(pts)
report={'maxLengthDeviationMm':float(10*drift.max()),'maxElbowDeg':float(angs[:,::2].max()),'maxKneeDeg':float(angs[:,1::2].max())}
with open(D/'LimbLengths.csv','w',encoding='utf-8-sig',newline='')as file:
 out=csv.writer(file);out.writerow(['id','frame','maxBoneLengthDeviationMm','leftElbowDeg','leftKneeDeg','rightElbowDeg','rightKneeDeg'])
 i=0
 for r in rows:
  for j in range(r['total']):out.writerow([r['id'],j+1,round(10*drift[i+j].max(),6),*np.round(angs[i+j],3)])
  i+=r['total']
for d in [D.parent/'Rebuild15',D]:
 q=np.load(d/'StressKeys08.npz')
 _,a=lengths(q['pos'][:,[q['joints'].tolist().index('J_'+k)for k in names[:83]]])
 z=np.load(d/'keys.npz');m=z['pos'][:,[z['names'].tolist().index(k)for k in names[:83]]]
 report[d.name]={'reviewStartDeg':np.round(a[0],2).tolist(),'reviewMaxDeg':np.round(a.max(0),2).tolist()}
 for k in ['AS00','BS00']:
  i=next(r['start'] for r in rows if r['id']==k)
  report[d.name][k]=lengths(m[i:i+1])[1][0].round(2).tolist()
print(report)
(D/'LimbLengths.json').write_text(json.dumps(report,indent=1))

