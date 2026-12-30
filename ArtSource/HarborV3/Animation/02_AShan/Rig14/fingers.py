from skin import *
from scipy.interpolate import PchipInterpolator
for s in ['_L','_R']:
 for finger in ['index','middle','ringFinger','little','thumb']:
  key=finger+s
  q=v[part(key)];centres=q[:128].reshape(16,8,3).mean(1)
  p=centres[0];ax=centres[-1]-p;ax/=np.linalg.norm(ax)
  verts=(q-p)@ax;length=(centres-p)@ax
  # continuous weights on proximal phalanx and glove rim
  js=weights[key][0]
  coeff=[0.,1.,2.,3.]
  breaks=[-.85,3,7,12] if finger=='thumb' else [-.96,3.2,8.2,12.8]
  z=np.interp(verts,np.interp(breaks,np.arange(16),length)+[-.9,0,0,0],coeff)
  if finger!='thumb':z[214:]=3.
  w=np.maximum(0.,1.-abs(z[:,None]-np.arange(4)))
  weights[key]=[js,w.tolist()]
json.dump(weights,open(D/'weights.json','w'))
