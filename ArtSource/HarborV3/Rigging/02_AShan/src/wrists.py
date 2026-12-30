from pathlib import Path
import numpy as np,json
from scipy.spatial.transform import Rotation
D=Path(__file__).resolve().parents[1]
z=np.load(D/'poses.npz');j=z['joints'].tolist();m=z['matrices'].reshape(-1,len(j),4,4)
out={}
for s in ['_L','_R']:
 a,b,c=[m[:,j.index('J_'+k+s),3,:3]for k in ['elbow','wrist','palm']]
 unit=lambda x:x/np.maximum(np.linalg.norm(x,axis=1)[:,None],1e-10)
 x=unit(b-a);y=unit(c-b);axis=unit(np.cross(y,x))
 ang=np.arccos(np.clip(np.sum(x*y,axis=1),-1,1))
 phi=np.maximum(ang-np.deg2rad(18),0)*.86
 if s=='_R':phi[27]=0
 R=Rotation.from_rotvec(axis*phi[:,None])*Rotation.from_matrix(m[:,j.index('J_wrist'+s),:3,:3].transpose(0,2,1))
 out[s]=np.degrees(np.unwrap(R.as_euler('xyz'),axis=0)).tolist()
 print(s,np.degrees(ang).max(),np.degrees(ang-phi).max())
json.dump(out,open(D/'wristAngles.json','w'))


