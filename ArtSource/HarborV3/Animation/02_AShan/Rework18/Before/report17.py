from skin import *
import skin as mod
mod.v[:]=np.load('Before/sculpt.npy');mod.weights=json.load(open('Before/weights.json'));mod.influences=mod.skinprep()
sys.argv=['extended.py','Baseline']
exec(open('extended.py').read())
new=np.load('Check17.npz');assert list(new['labels'])==labels
new=new['metrics']
with open('Review197.csv','w',newline='',encoding='utf-8-sig') as f:
 writer=csv.writer(f);groups=['arm_L','arm_R','trousers_L','trousers_R']
 writer.writerow(['ID','动作','帧数','翻面峰值','相交计数']+[k+x for k in groups for x in ['旧最短比','新最短比','新最短帧','旧最长比','新最长比','新最长帧']])
 for r in rows:
  sl=slice(r['start'],r['start']+r['total']);a=out[sl];b=new[sl]
  line=[r['id'],r['name'],r['total'],int(b[:,2:4*len(keys):4].sum(1).max()),int(b[:,4*len(keys):-1].sum())]
  for k in groups:
   ids=np.array([4*i for i,key in enumerate(keys) if key.startswith(k)])
   lo=b[:,ids].min(1);hi=b[:,ids+1].max(1)
   line.extend([a[:,ids].min(),lo.min(),lo.argmin()+1,a[:,ids+1].max(),hi.max(),hi.argmax()+1])
  writer.writerow(line)
