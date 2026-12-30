from skin import *
from scipy.spatial import cKDTree
import re
L=D/'JointPlay'
ma=np.memmap(D/'MayaMesh.bin',dtype='f',mode='r').reshape(len(rows),-1,3)
stats=[];metrics=np.load(D/'JointFinal.npz');l=metrics['labels'].tolist();m=metrics['metrics']
def size(q):return np.linalg.norm(q,axis=-1)
for n,r in enumerate(rows):
 f=r['start'];t=f+max(1,r['first'])-1;h=f+r['total'];p=skin(t)
 ana=float(size(ma[n]-p).max())
 j=np.array([names.index(k) for k in ['heel_L','heel_R','ball_L','ball_R']])
 shoe=pos[f:h,j];gap=size(np.diff(shoe,axis=0));floor=shoe[:,:,1]<.08;gap[~(floor[1:]&floor[:-1])]=0
 lamp=pos[f:h,names.index('lamp_R')];beam=pos[f:h,names.index('beam_R')]-lamp
 limb=[k for k,x in enumerate(l) if x.startswith('arm_') and '.' in x]
 stats.append(dict(id=r['id'],name=r['name'],frames=r['total'],meshCm=ana,armMin=m[f:h,limb[::4]].min(),armMax=m[f:h,limb[1::4]].max(),lightLengthErrorCm=np.ptp(size(beam)),footMotionCm=gap.max(),footFrame=gap.argmax()//4+2,loopCm=size(pos[h-1]-pos[f]-[0,0,r['travelCm']]).max() if r['loop'] else ''))
print('maya',max(x['meshCm'] for x in stats),'arms',min(x['armMin'] for x in stats),max(x['armMax'] for x in stats),'foot',sorted([(round(float(x['footMotionCm']),2),x['id'])for x in stats],reverse=True)[:10])
if (L/'bones.txt').exists():
 bones=(L/'bones.txt').read_text(encoding='utf-8-sig').splitlines()
 idx=[names.index(k) for k in bones]
 for file in sorted(L.glob('play*.csv')):
  start=int(file.stem[4:]);log=list(csv.reader(open(file,encoding='utf-8-sig')))
  points=np.fromfile(L/('joints%d.bin'%start),'f').reshape(-1,len(idx),3)*[-100,100,100]
  raw=np.fromfile('Temp/AShanRebuild15Mesh%d.bin'%start,'f').reshape(len(log),-1,3)*[-100,100,100]
  t=0
  for j,(id,total,missing,outside,ground,count) in enumerate(log):
   i=start+j;r=rows[i];assert r['id']==id
   a=r['start'];b1=a+int(total)
   err=size(points[t:t+int(total)]-pos[a:b1,idx]);t+=int(total)
   meshErr=max(cKDTree(ma[i]).query(raw[j])[0].max(),cKDTree(raw[j]).query(ma[i])[0].max())
   stats[i].update(bonesCm=err.max(),worst=bones[err.argmax()%len(idx)],worstFrame=err.argmax()//len(idx)+1,unitySurfaceCm=meshErr,missing=missing,outside=outside,ground=ground)
 s=[x for x in stats if 'bonesCm' in x]
 if s:print('Unity',len(s),max(x['bonesCm'] for x in s),max(x['unitySurfaceCm'] for x in s),sorted([(float(x['bonesCm']),x['id'],x['worst'])for x in s],reverse=True)[:4])
with open(D/'JointQA.csv','w',newline='',encoding='utf-8-sig') as f:
 w=csv.DictWriter(f,fieldnames=list(max(stats,key=len)));w.writeheader();w.writerows(stats)
