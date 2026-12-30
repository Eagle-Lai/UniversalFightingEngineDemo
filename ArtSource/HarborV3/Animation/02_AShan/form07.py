from skin import *
v=np.load(D/'Round06/sculpt.npy').copy()
def unit(p):return p/np.maximum(np.linalg.norm(p,axis=-1,keepdims=True),1e-9)
def bell(h,x,s):return np.exp(-((h-x)/s)**2)
for side,sg in [('_L',1),('_R',-1)]:
 for arm in [True,False]:
  k=('arm' if arm else 'trousers')+side
  a,j,z=[names.index(n+side) for n in (['shoulder','elbow','wrist'] if arm else ['hip','knee','ankle'])]
  up=unit(P[a]-P[j]);down=unit(P[z]-P[j]);axis=unit(down-up);outer=-unit(up+down)
  width=np.cross(axis,outer)
  if width[0]*sg<0:width*=-1
  q=v[part(k)];delta=q-P[j];h=delta@axis;d=delta@outer;s=delta@width;r=np.maximum(.01,np.hypot(d,s));u=d/r;l=s/r
  f=np.maximum(u,0);b0=np.maximum(-u,0)
  if arm:
   # Shape in the local hinge plane. Distinct triceps insertion, two epicondyles and radial muscle belly.
   dd=-u*(1.18*bell(h,-15,6.9)+.28*bell(h,11,4.7))
   dd+=f**4*(.14*bell(h,.25,2.5)-.15*bell(h,-3.1,2.35)-.10*bell(h,3.8,2.4))
   dd+=b0**2*(.28*bell(h+.28*s,-.8,1.44)-.24*bell(h,-5.7,3.0))
   ds=l*(.51*bell(h,-3.6,3.1)+.16*bell(h,-7,3.8)-.26*bell(h,1.6,1.5))
   ds+=l**3*((.63-.18*l)*bell(h,-.84,1.65)+.38*bell(h,6.8+.24*d,3.8))
   ds+=np.maximum(0,l)**2*(.44*bell(h,.9+.64*d,4.3)-.20*bell(h,12,3.1))
   dd-=.35*f*bell(h,-8,4.6)*bell(s,0,2.0)
   dh=.24*f**3*bell(h,.3,1.6)
  else:
   # Patella has a wide superior edge and narrower inferior pole. Carry the cloth across it.
   dd=f**2*(.24*bell(h,-.5,3.1)-.04*bell(h,-4.2,2.9)+.74*bell(h,4.0,2.3))
   dd+=b0**2*(.47*bell(h+.2*s,.6,1.5)-.26*bell(h+.19*s,-2.4,1.8))
   ds=l*(.68*bell(h,.1,2.8)+.56*bell(h,-4.5,2.7)-.52*bell(h,4.3,2.6))
   ds+=l**3*(.44*bell(h+.18*d,-1.5,1.75)-.38*bell(h+.2*d,2.1,1.55))
   dh=-.29*bell(h,1.9,1.9)*f**3
   fade=np.clip((h+10)/3,0,1)*np.clip((10-h)/3,0,1);dd*=fade;ds*=fade;dh*=fade
  q+=dd[:,None]*outer+ds[:,None]*width+dh[:,None]*axis
  # Fair the longitudinal silhouette across rings without moving the cuff or the hem.
  n=24 if arm else 28
  lo,hi=(13,25) if arm else (3,16)
  for repeat in range(2):
   i=np.arange(lo*n,hi*n)
   rate=(.16 if arm else .22)*np.exp(-(h[i]/(7 if arm else 6))**4)
   where=q[i]
   a=q[i-n]-where;b=q[i+n]-where
   m=unit(a)+unit(b)
   q[i]+=m*(rate*np.minimum(np.linalg.norm(a,axis=1),np.linalg.norm(b,axis=1)))[:,None]
np.save(D/'sculpt.npy',v)

