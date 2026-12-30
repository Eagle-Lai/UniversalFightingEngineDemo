from pathlib import Path
import numpy as np,json,sys
from PIL import Image,ImageDraw
from scipy.spatial import cKDTree
D=Path(__file__).resolve().parents[1];S=D.parents[1]/'Characters'/D.name
A=np.load(D/'poses.npz');V=A['points'];M=np.load(D/'02_AShan_mesh.npz');T=M['tri'];U=M['uv'].reshape(-1,3,2);b=M['bounds']
names=A['names'].tolist()
def part(n):
 i=names.index(n);return V[:,b[i]:b[i+1]]
def dist(a,b):return np.linalg.norm(b-a,axis=-1)
def metrics(x):
 return [float(np.min(x)),float(np.median(x)),float(np.max(x))]
atlas=json.load(open(D/'atlas.json'));grid=np.zeros((2048,2048),int)
for l,t,w,h in atlas['rects'].values():grid[t:t+h,l:l+w]+=1
a,c,d=U.transpose(1,0,2);p=c-a;q=d-a;uv=abs(p[:,0]*q[:,1]-p[:,1]*q[:,0])
a,c,d=V[0,T].transpose(1,0,2);area=np.linalg.norm(np.cross(c-a,d-a),axis=1)
out=dict(height=V[0].ptp(0).tolist() if hasattr(V[0],'ptp') else np.ptp(V[0],0).tolist(),uvCoverage=float(uv.sum()/2),zeroUV=int((uv<1.e-13).sum()),overlapRectPixels=int((grid>1).sum()),area_cm2=metrics(area*.5),texelsPerCm_p10_p50_p90=np.percentile(np.sqrt(uv/area)*2048,[10,50,90]).tolist(),openEdges=0)
e=np.sort(np.concatenate([T[:,[i,(i+1)%3]] for i in range(3)]),axis=1);edges,counts=np.unique(e,axis=0,return_counts=True);out['openEdges']=int((counts==1).sum());out['nonmanifoldEdges']=int((counts>2).sum())
base=dist(*V[0,edges.T]);series=[]
pairs=[('hood_welt','collar_lip'),('cuff_L','lamp_case_L'),('pouch','trousers_L'),('pouch','trousers_R'),('arm_R','jacket'),('arm_L','jacket'),('glove_R','pouch'),('glove_L','pouch'),('arm_L','hood'),('arm_R','hood')]
for i,v in enumerate(V):
 row={'t':i+1}
 for side in ['_L','_R']:
  sole=part('sole'+side)
  row['ground'+side]=float(sole[i,:,1].min())
  row['slide'+side]=float(dist(sole[i].mean(0),sole[max(i-1,0)].mean(0))) if max(sole[i,:,1].min(),sole[max(i-1,0),:,1].min())<.05 else None
 for a,b1 in pairs:row[a+'-'+b1]=float(cKDTree(part(a)[i]).query(part(b1)[i])[0].min())
 ratio=dist(*v[edges.T])/base
 row['stretch']=metrics(ratio[base>.2]);series.append(row)
from scipy.spatial import ConvexHull
for i,row in enumerate(series):
 h=ConvexHull(part('pouch')[i]).equations
 for side in ['_L','_R']:
  z=part('trousers'+side)[i]
  row['pouchHull'+side]=float((z@h[:,:3].T+h[:,3]).max(1).min())
print('pouch worst',min((q['pouchHull_L'],q['t'])for q in series))
out['contacts']=series
if len(sys.argv)>1:
 out['silhouetteIoU']={}
 for n,j,k in [('front',0,1),('back',0,1),('side',2,1),('top',0,2)]:
  ref=Image.open(next(Path(sys.argv[1]).glob('*_'+n+'.png'))).getchannel('A').resize((1536,1536))
  frame=Image.new('1',ref.size);draw=ImageDraw.Draw(frame)
  xy=V[0][:,[j,k]]*[(-6 if n in ('side','back') else 6),(6 if n=='top' else -6)]+[768,768 if n=='top' else 1290]
  for f in T:draw.polygon(xy[f].ravel().tolist(),1)
  r=np.asarray(ref)>127;q=np.asarray(frame);out['silhouetteIoU'][n]=float((r&q).sum()/(r|q).sum())
print({k:v for k,v in out.items() if k!='contacts'})
print('worst slide cm',[(s,max((r['slide'+s] or 0,r['t']) for r in series)) for s in ['_L','_R']],max((r['stretch'][2],r['t']) for r in series))
json.dump(out,open(D/'deformation.json','w'),indent=1)



