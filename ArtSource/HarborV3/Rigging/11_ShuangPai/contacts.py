
from pathlib import Path
from PIL import Image,ImageDraw,ImageFont
import numpy as np,sys,math,json
W=Path(sys.argv[2]);N=int(sys.argv[1]);D=next(W.glob('%02d_*'%N+'/weights.json')).parent;key=D.name
a=np.load(W/(key+'.npz'));b=np.load(W/(key+'_mesh.npz'));v=a['points'];names=a['names'].tolist()
tri=b['tri'];uv=b['uv'];bounds=b['bounds']


def hits(x,y):
 # Fast AABB rejection then Moller-Trumbore proper crossings in both directions.
 a,b=x.min(1),x.max(1);c,d=y.min(1),y.max(1)
 l=np.maximum(a.min(0),c.min(0));h=np.minimum(b.max(0),d.max(0))
 if (h<l).any():return 0
 i=((a<=h)&(b>=l)).all(1);j=((c<=h)&(d>=l)).all(1)
 a,b,x=a[i],b[i],x[i];c,d,y=c[j],d[j],y[j]
 if not len(x) or not len(y):return 0
 i,j=np.where((a[:,0,None]<d[:,0])&(b[:,0,None]>c[:,0]))
 for axis in (1,2):
  mask=(a[i,axis]<d[j,axis])&(b[i,axis]>c[j,axis]);i=i[mask];j=j[mask]
 if not len(i):return 0
 def test(p,q):
  u=q[:,1]-q[:,0];w=q[:,2]-q[:,0];ans=np.zeros(len(p),bool)
  dot=lambda x,y:np.einsum('ij,ij->i',x,y)
  for k in range(3):
   o=p[:,k]-q[:,0];e=p[:,(k+1)%3]-p[:,k];s=np.cross(e,w);det=dot(u,s);inv=np.divide(1,det,out=np.zeros_like(det),where=abs(det)>1e-7)
   m=dot(o,s)*inv;t=np.cross(o,u);n=dot(e,t)*inv;z=dot(w,t)*inv
   ans|=(m>0)&(n>0)&(m+n<1)&(z>.0001)&(z<.9999)
  return ans
 return int((test(x[i],y[j])|test(y[j],x[i])).sum())
pairs=[]
def pair(parts,others,layer=False):
 for part in parts.split():
  for other in others.split():pairs.append((part,other,layer))
for s in ['_L','_R']:
 pair('glove'+s,'jacket trousers'+s)
 pair(('upper_arm' if N==7 else 'arm')+s,'jacket',True)
 pair('trousers'+s,'pants_seat',True)
 if N==6:
  pair('whisker'+s+' tusk'+s,'glove'+s+' cable_cuff'+s+' jacket')
  pair('anchor_flukes','trousers'+s)
 if N==7:
  pair('upper_arm'+s,'cape_yoke',True)
  pair('parasol_handle_L','glove_L',True)
 if N==8:
  pair('wing01'+s+' wing02'+s+' wing03'+s,'arm'+s+' jacket')
  pair('heel_fin'+s,'trousers'+s)
 if N==9:
  pair('disc_L','arm'+s+' jacket octopus_mantle')
  pair('arm'+s,'cape_front',True)
  pair('chart','trousers'+s+' arm'+s+' cape_back')
 if N==10:
  pair('rotor'+s,'jacket trousers'+s)
  pair('brake_L','arm_L',True)
 if N==11:
  pair('red_drum_R blue_drum_L','jacket face')
  pair('tassel_mid tassel_L tassel_R','trousers'+s,True)
if N==7:pair(' '.join('parasol_fabric_%02d_L'%i for i in range(1,8)),'face hair_bun')
if N==9:pair('pen_R','tendril_outer_R',True)
if N==11:pair('red_drum_R','blue_drum_L')
ts=list(range(0,121,5))
by={n:tri[(tri[:,0]>=bounds[i])&(tri[:,0]<bounds[i+1])] for i,n in enumerate(names)}
out={'sampleFrames':[i+1 for i in ts],'paired':{}}
for x,y,layer in sorted(set(pairs)):
 counts=[hits(v[t,by[x]],v[t,by[y]]) for t in ts]
 out['paired'][x+' | '+y]={'assembly':layer,'crossings':counts}
 if max(counts):print(x,y,counts[0],max(counts),ts[counts.index(max(counts))]+1,layer)
(D/'contacts.json').write_text(json.dumps(out,indent=1))

