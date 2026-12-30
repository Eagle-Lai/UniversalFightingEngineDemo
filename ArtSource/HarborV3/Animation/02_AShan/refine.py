from skin import *
weights=json.load(open(base/'weights.json'))
from scipy.spatial import cKDTree
for k,(labels,w) in weights.items():
 a=v[part(k)];x,y,z=a.T;w=np.array(w)
 def ramp(t,knots,order):
  q=np.interp(t,knots,range(len(knots)))
  for j,l in enumerate(order):w[:,labels.index(l)]=np.maximum(0,1-abs(q-j))
 s=k[-2:]
 if k.startswith(('middle','little','index','ringFinger','thumb')):
  # Continuous distance along finger including duplicated tip vertices.
  line=a[:128].reshape(16,8,3).mean(1);d,ix=cKDTree(line).query(a,k=16)
  m=np.exp(-d*d/1.25);t=(ix*m).sum(1)/m.sum(1)
  ramp(t,[0,3,7.5,12.5],labels)
  for h,j in cKDTree(a).query_pairs(.015):w[h]=w[j]=(w[h]+w[j])/2
 if k=='pants_seat':
  left=np.clip((x-1)/10,0,1)*np.clip((94-y)/23,0,1);right=np.clip((-x-1)/10,0,1)*np.clip((94-y)/17,0,1)
  w=np.stack([right,1-left-right,left],1)
 if k.startswith('trousers'):
  # Fit trim and seam vertices to same longitudinal profile as cloth
  ramp(y,[28,47,63,86,103],labels)
  u=np.clip((y-63)/23,0,1);mask=(y>63)&(y<86);w[mask,3]=(u[mask]*u[mask]*(3-2*u[mask])*.42+.58*u[mask]);w[mask,2]=1-w[mask,3]
 if k=='thigh_tab':
  w[:]=0;w[:,labels.index('hip_R')]=1
 if k.startswith('sock'):ramp(y,[10,24],labels)
 if k.startswith('arm_'):
  # Ease original longitudinal profile, keep crease centred.
  q=w@np.array([0,1,3,4,2])
  q=.61*q+.39*np.repeat(q.reshape(36,24).mean(1),24)
  ramp(q,[0,1,2.10,3.04,4],[labels[j] for j in [0,1,4,2,3]])
 if k.startswith('zip_edge') or k=='jacket':
  if len(labels)==3:ramp(y,[89,110,131],labels)
 assert np.max((w>0).sum(1))<=2 and np.allclose(w.sum(1),1)
 weights[k]=[labels,w.tolist()]
json.dump(weights,open(D/'weights.json','w'))
