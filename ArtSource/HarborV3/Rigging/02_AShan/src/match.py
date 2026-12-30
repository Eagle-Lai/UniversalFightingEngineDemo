"""Compare every expanded Unity seam vertex to original Maya part-local index over 121 frames."""
import numpy as np, json,csv
from pathlib import Path
from scipy.spatial import cKDTree
D=Path(__file__).resolve().parents[1]
z=np.load(D/'poses.npz');p=z['points'];b=np.load(D/'02_AShan_mesh.npz')['bounds'];names=z['names'].tolist()
u=np.fromfile('Temp/AShan2025/whole.bin',np.float32).reshape(121,-1,3)*[-100,100,100]
result={};ix=np.full(u.shape[1],-1,int)
for n,r,l in csv.reader(open(D/'Ranges.csv')):
 i=names.index(n[4:]);s=slice(int(r),int(r)+int(l))
 dist,ind=cKDTree(p[0,b[i]:b[i+1]]).query(u[0,s])
 ix[s]=ind+b[i]
assert ix.min()>=0
e=np.linalg.norm(p[:,ix]-u,axis=2)
result.update(frames=len(e),vertices=len(ix),maxCm=float(e.max()),medianCm=float(np.median(e)),above1mm=int((e>.1).sum()),worstFrame=int(e.argmax()//len(ix)+1),worstVert=int(e.argmax()%len(ix)))
print(result)
result['byFrameCm']=e.max(1).tolist()
json.dump(result,open(D/'MeshDelta.json','w'),indent=1)
