from skin import *
import shutil
prior=D/'Before'/'PlayA'
prior.mkdir(parents=True,exist_ok=True)
for name in ['Extra14.csv','Extra14.npz','JointQA.csv','UnityFull.csv','PlaySummary.json','JointPlay/Ground0.csv','JointPlay/A07_0.jpg','JointPlay/A08_0.jpg','JointPlay/40F010.jpg','LimbSurface.csv']:
 f=D/name
 if not(prior/f.name).exists():shutil.copyfile(f,prior/f.name)
for f in ['A07','A08']:
 a=np.load(D/'Extra14.npz')
 for t in range(next(x['total']for x in rows if x['id']==f)):
  i=frame(f,t+1);m=a['metrics'][i];labels=a['labels']
  if m[np.where(np.char.find(labels,'/')>=0)].sum():print(f,t+1,[str(k)for k,b in zip(labels,m)if '/' in k and b])
