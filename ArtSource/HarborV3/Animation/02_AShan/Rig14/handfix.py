from skin import *
import shutil
from scipy.spatial.transform import Rotation as R
if not (D/'PreGlass.npz').exists():shutil.copyfile(D/'keys.npz',D/'PreGlass.npz')
z=np.load(D/'PreGlass.npz');data=z['data'];pos=z['pos'];mat=z['mat']
sk=json.load(open(D/'skeleton.json'))
a=names.index('shoulder_R');parent=names.index('clavicle_R')
chain=['shoulder_R']
for n in chain:chain.extend(k for k,v0 in sk.items() if v0[0]==n)
ids=[names.index(n)for n in chain]
print('right chain',len(ids))
for key,peak,inward,outward in [('A07',4,3,4.8),('A08',7,4.5,6)]:
 r=next(x for x in rows if x['id']==key)
 for i in range(1,r['total']+1):
  ang=(i-peak)/(inward if i<peak else outward)
  if abs(ang)>=1:continue
  u=(1+np.cos(np.pi*ang))*.5
  t=frame(key,i);o=pos[t,a]
  g=R.from_euler('xyz',np.array([6.5,-3.5,0])*u,degrees=True).as_matrix()
  pos[t,ids]=o+(pos[t,ids]-o)@g.T;mat[t,ids]=g@mat[t,ids]
  new=R.from_matrix(mat[t,parent].T@mat[t,a]).as_euler('xyz',degrees=True)
  data[t,a,3:]=new+360*np.round((data[t,a,3:]-new)/360)
np.savez(D/'keys.npz',names=names,data=data,pos=pos,mat=mat)
