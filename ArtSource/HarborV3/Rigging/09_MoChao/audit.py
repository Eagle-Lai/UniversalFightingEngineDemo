
from pathlib import Path
from PIL import Image,ImageDraw,ImageFont
import numpy as np,sys,math,json
W=Path(sys.argv[2]);N=int(sys.argv[1]);D=next(W.glob('%02d_*'%N+'/weights.json')).parent;key=D.name
a=np.load(W/(key+'.npz'));b=np.load(W/(key+'_mesh.npz'));v=a['points'];names=a['names'].tolist()
tri=b['tri'];uv=b['uv'];bounds=b['bounds']

def mesh(n,p=v):
 i=names.index(n);return p[:,bounds[i]:bounds[i+1]]
def dist(x):return np.linalg.norm(x,axis=-1)
def near(m,n,ix=None):
 p=mesh(m);q=mesh(n)
 if ix is not None:p=p[:,ix]
 ans=[]
 for j in range(0,121,2):
  x=p[j];y=q[j]
  if np.max(np.maximum(x.min(0)-y.max(0),y.min(0)-x.max(0)))>10:ans.append(11.);continue
  # Distances capped for separated surfaces
  ans.append(float(dist(x[::max(1,len(x)//110),None]-y[::max(1,len(y)//400)]).min()))
 return [round(ans[0],3),round(min(ans),3),round(max(ans),3),2*int(np.argmin(ans))+1]
assert np.isfinite(v).all()
r={'frames':len(v),'reset':float(dist(v[-1]-v[0]).max()),'stationaryBoot':float(dist(mesh('boot_R')-mesh('boot_R')[0]).max()),'soleMin':float(mesh('boot_L')[:,:,1].min()),'seams':{},'surfaceSamples':{},'edges':{},'travel':{}}
for s in ('_L','_R'):
 for n in ['index','middle','ringFinger','little','thumb']:
  r['seams'][n+s]=near(n+s,'glove'+s,slice(0,8))
 for n,m in [('glove'+s,'jacket'),('glove'+s,'trousers'+s),('arm'+s if N!=7 else 'upper_arm'+s,'jacket'),('trousers'+s,'pants_seat')]:
  r['surfaceSamples'][n+' / '+m]=near(n,m)
for n,m in ([('glove_L','tusk_L'),('glove_R','tusk_R'),('tusk_L','jacket'),('anchor_flukes','trousers_L'),('whisker_R','cable_cuff_R'),('anchor_flukes','payout')] if N==6 else [('parasol_fabric_04_L','face'),('parasol_handle_L','glove_L'),('cape_yoke','upper_arm_L')] if N==7 else [('wing01_L','arm_L'),('wing_chip_L','wing01_L')] if N==8 else [('disc_L','glove_L'),('tendril_outer_R','pen_R')] if N==9 else [('brake_L','rotor_L'),('heel_wheel_R','heel_fork_R')] if N==10 else [('red_drum_R','blue_drum_L'),('tassel_L','trousers_L')]):
 r['surfaceSamples'][n+' / '+m]=near(n,m)
edges=np.unique(np.sort(np.vstack([tri[:,i] for i in [[0,1],[1,2],[2,0]]]),1),axis=0)
for i,n in enumerate(names):
 e=edges[(edges[:,0]>=bounds[i])&(edges[:,0]<bounds[i+1])]
 base=dist(v[0,e[:,0]]-v[0,e[:,1]]);e=e[base>.08];base=base[base>.08]
 if not len(e):continue
 q=dist(v[:,e[:,0]]-v[:,e[:,1]])/base
 r['edges'][n]=[round(float(x),4) for x in [q.min(),np.percentile(q,.5),np.percentile(q,99.5),q.max()]]
 r['travel'][n]=round(float(dist(np.diff(mesh(n),axis=0)).max()),4)
if N==6:
 r['landing']=float(mesh('anchor_flukes')[100,:,1].min());r['winchDegrees']=float(np.ptp(a['rows'][:,list(a['joints']).index('J_winch'),3]))
if N==10:r['wheels']=[float(mesh('heel_wheel_R')[:,:,1].min()),float(mesh('heel_wheel_R')[:,:,1].min(1).max())]
print({k:x for k,x in r.items() if k not in ['seams','edges','travel']})
print('strain',sorted(r['edges'].items(),key=lambda e:-e[1][2])[:9])
print('step',sorted(r['travel'].items(),key=lambda e:-e[1])[:5])
(D/'deformation.json').write_text(json.dumps(r,indent=1))

