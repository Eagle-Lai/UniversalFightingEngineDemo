from pathlib import Path
import os,numpy as np,json
H=Path(os.environ['AS12']); M=H.parent; base=M.parents[1]/'Rigging'/M.name
D=M.parents[1]/'Animation'/M.name
mesh=np.load(base/'02_AShan_mesh.npz');tri=mesh['tri'].reshape(-1,3);b=mesh['bounds']
parts=np.load(base/'poses.npz')['names'].tolist()
def part(k):
 i=parts.index(k);return slice(b[i],b[i+1])
def unit(q):return q/np.maximum(np.linalg.norm(q,axis=-1,keepdims=True),1.e-10)
orig=np.load(D/'Anatomy11/MayaRest.npy')
v=orig.copy()
np.set_printoptions(precision=2,suppress=True)
def frame(s):
 tag='_R' if s==-1 else '_L'
 j=json.load(open(base/'skeleton.json'))
 sh,e,w,p=[np.array(j[k+tag][1]) for k in ('shoulder','elbow','wrist','palm')]
 down=unit(w-e);width=unit(v[part('index'+tag)][:8].mean(0)-v[part('little'+tag)][:8].mean(0))
 back=unit(np.cross(down,width))*(-s)
 return w,np.array([back,down,unit(np.cross(back,down))*(-s)])

def spline(*a):
 from scipy.interpolate import PchipInterpolator
 return PchipInterpolator(*a)
def G(x,c,w):return np.exp(-((x-c)/w)**2)
def sat(x):return np.clip(x,0,1)
def soft(x):return sat(x)**2*(3-2*sat(x))
def sideKey(s):return '_L' if s>0 else '_R'
def basis(s):
 tilt=np.deg2rad(17.5)
 U=np.array([s*np.sin(tilt),-np.cos(tilt),0.])
 X=np.array([s*np.cos(tilt),np.sin(tilt),0.])
 Z=np.array([0.,0.,1.])
 return np.array([s*16.35,142.65,0.]),U,X,Z
# In cm from the top of the cap. Rings 19 and 34 correspond to elbow and wrist.
stations=np.array([0,1.12,2.62,4.85,6.7,8.5,10.3,12.2,14.7,16.55,18.35,20.24,22.12,24.69,26.56,28.38,30.35,32.12,34.1,35.8,37.55,39.05,40.73,43.1,44.66,46.4,48.1,49.84,52.15,53.71,55.46,57,58.4,60.83,62.7,64.2])
def arm(s):
 tag=sideKey(s)
 origin,U,X,Z=basis(s)
 # New cross-sections in one straight bone frame. Avoid a second hinge in the radius.
 t=stations[:,None]
 r=-s*np.arange(24)[None,:]*np.pi/12
 a=np.sin(r); f=np.cos(r)
 def lobe(y,w):return np.exp((np.cos(r-y*np.pi/180)-1)*2/(w*w))
 def profile(kn):return spline(*np.array(kn).T)(t)
 out=profile([(0,.54),(1.12,4.2),(2.62,6.1),(5.3,7.68),(8.7,8.02),(12.2,7.42),(16.55,5.92),(19.6,5.43),(23,5.34),(27,4.85),(31,4.09),(33.5,3.86),(35.8,3.88),(38,4.10),(41,4.46),(44.7,4.27),(48,3.74),(53,2.94),(57,2.4),(60,2.28),(63,2.40),(64.2,2.1)])
 inside=profile([(0,.54),(1.12,4.05),(2.62,5.35),(6,6.46),(10,6.29),(14,5.68),(19,5.07),(23,5.09),(28,4.70),(31,4.13),(33.4,4.0),(35.3,4.04),(37.5,3.85),(41,4.16),(44,4.26),(48,3.84),(54,2.86),(59,2.32),(62,2.28),(64.2,2.05)])
 front=profile([(0,.55),(1.12,4.18),(2.62,5.74),(5.9,6.94),(9,6.8),(13.2,5.94),(16,5.41),(19,5.63),(23.6,5.99),(27,5.37),(31.5,3.68),(34.1,3.06),(35.8,2.88),(39.4,3.97),(43,4.32),(48,3.94),(54,3.34),(58.4,2.98),(62,2.91),(64.2,2.32)])
 back=profile([(0,.55),(1.12,4.26),(2.62,5.95),(6.7,7.03),(10,6.79),(15,5.83),(20,6.17),(23.4,5.97),(27,5.42),(31,4.2),(33,3.8),(35.8,3.74),(38.8,3.63),(42.6,3.9),(46.5,3.72),(51,3.29),(56,2.96),(60.5,2.82),(63,2.87),(64.2,2.4)])
 # Oblique deltoid insertions, narrow lateral V above the brachialis.
 d=.76*lobe(83,.56)*G(t,11.5,6.3)+.33*lobe(37,.55)*G(t,8.8,5.3)
 d-=.69*lobe(47+1.45*(t-13),.32)*G(t,15.6,5.1)+.58*lobe(126-1.8*(t-14),.34)*G(t,16.8,4.65)
 d+=.50*lobe(144,.54)*G(t,11,4.7)-.42*lobe(81,.35)*G(t,19.8,2.6)
 # Separate biceps belly, brachialis, medial and lateral triceps, flat distal tendon.
 d+=.80*lobe(-6,.59)*G(t,23.55,5.55)+.68*lobe(76,.42)*G(t,26,5.7)
 d-=.55*lobe(42,.29)*G(t,24.7,6.05)+.56*lobe(-57,.31)*G(t,24,6.4)
 d+=.66*lobe(134,.54)*G(t,20.8,5.1)+.58*lobe(-145,.58)*G(t,23.4,6.4)
 d-=.35*lobe(177,.38)*G(t,27.8,4.5)+.44*lobe(105,.29)*G(t,26.6,4.7)
 # Asymmetric low crest on the ulna and two separate bony prominences.
 d+=.68*lobe(-94,.47)*G(t,34.75,1.65)+.49*lobe(102,.37)*G(t,34.42,1.93)
 d+=1.00*lobe(-169,.47)*G(t,35.62,2.39)-.46*lobe(-134,.35)*G(t,34.5,2.12)-.35*lobe(141,.32)*G(t,35.3,1.8)
 d+=.44*lobe(-11,.21)*G(t,32.6,3.3)-.27*lobe(2,.45)*G(t,35.6,1.12)
 # Long ridge from lateral humerus across the radius, shorter flexor and extensor heads.
 d+=.91*lobe(69-1.84*(t-35),.46)*G(t,38.1,7.8)+.52*lobe(118-1.06*(t-37),.53)*G(t,42.7,5.7)
 d-=.43*lobe(92-1.75*(t-37),.255)*G(t,39.6,5.7)+.42*lobe(31-1.25*(t-39),.24)*G(t,40,6.4)
 d+=.51*lobe(-46+2.4*(t-36),.57)*G(t,41.6,5.45)+.38*lobe(-78,.48)*G(t,44,5.49)
 d+=.29*lobe(-149,.25)*G(t,45,9.8)-.28*lobe(-120,.3)*G(t,46.8,8.6)
 d+=.22*(lobe(-18,.21)+lobe(13,.22))*G(t,53.9,5.05)+.28*lobe(161,.29)*G(t,58.35,1.8)
 d*=soft(t/4.5)
 # Boxier distal plane, slight triangular section at the olecranon.
 x=a*(np.where(a>0,out,inside)+d+.7*f*f*G(t,35.3,3.3)+.65*f*f*G(t,58,6.8))
 z=f*(np.where(f>0,front,back)+d+.58*a*a*G(t,58,7.0))
 h=t-.32*a*G(t,9,5.25)+.86*a*G(t,35,3.85)+.57*f*G(t,19,6.3)-.54*f*G(t,35.8,2.1)
 h+=.47*a*G(t,45,6)
 q=v[part('arm'+tag)].reshape(-1,24,3)
 # Flatten and slope the superior plane into the jacket at the acromion.
 h+=.315*x*G(t,0,6.7)+.08*(1-f*f)*G(t,1,4.0)-.25*G(t,12.3,3.75)*lobe(77,.37)
 x-=1.02*G(t,0,6.5)
 x+=.23*G(t,18.8,6)-.13*G(t,38.4,4.62)+np.maximum(a,0)*(-.39*G(t,6.4,5.84)+.25*G(t,17.9,3.5))
 z+=.13*G(t,35.64,3.6)+f*(.3*G(t,15,3.8)-.23*G(t,7.4,4.3))
 q[:]=origin+x[:,:,None]*X+h[:,:,None]*U+z[:,:,None]*Z
 for _ in range(2):q[1:6]=q[1:6]*.60+.20*(q[:5]+q[2:7])
 # Shape the upper silhouette in front and side projections, rounding the acromial plane.
 q[:4,:,1]+=np.array([-.24,.28,.29,.06])[:,None]*f**2
 q[:3,:,1]+=np.array([-.14,.07,.04])[:,None]*a**2
 q[1:4,:,2]*=np.array([1.046,1.026,1.018])[:,None]
 q[13:23]=.745*q[13:23]+.1275*(q[12:22]+q[14:24])
 q[19,:,2]+=.082*lobe(-170,.51)[0]
 cap=v[part('shoulder_cap'+tag)]
 from scipy.spatial import cKDTree
 old=orig[part('arm'+tag)][:24]
 dist,ind=cKDTree(old).query(cap)
 cap[:]=np.where((dist<.01)[:,None],q[0][ind],q[0].mean(0))

def hand(s):
 tag=sideKey(s);O,U,X,Z=basis(s);W=O+62.7*U
 w,old=frame(s)
 rot=np.deg2rad(12)
 basis2=np.array([X*np.cos(rot)-Z*np.sin(rot),U,Z*np.cos(rot)+X*np.sin(rot)])
 # Local coordinates in cm: dorsal, distal, radial. Thumb is opposed, other digits lightly splayed.
 def local(k):return (orig[part(k+tag)]-w)@old.T
 def put(k,t):v[part(k+tag)]=W+t@basis2
 for k in ['lamp_case','lamp_glass','cuff','glove']:
  t=local(k);x,y,z=t.T
  if k=='cuff':x*=.84;z*=.925
  elif k=='glove':
   fac=soft((y+2)/6)
   z*=.96+.18*fac
   y[14:28]-=.19
   x[:44]+=.23*fac[:44]*sat(-x[:44])*G(z[:44],0,1.5)-.35*fac[:44]*sat(-x[:44])*G(z[:44],2.6,1.75)
   x[44:102]*=.70;z[44:102]*=.79
   y+=.44*soft((y+.4)/7)
   # Form the transverse palmar arch and rounded transition to all four MCPs.
   z[14:28]*=.937
   x[14:28]-=.19*G(z[14:28],-2.2,1.6)*sat(-x[14:28])
   x[28:42]*=2.56
   z[28:42]*=2.16
   y[28:42]=8.03-.34*(z[28:42]/4)**2+.11*z[28:42]
   x[28:42]-=.16*(z[28:42]/4)**2
   x[43]=-.02;y[43]=8.05;z[43]=0
  else:y+=.34;z+=.15
  put(k,t)
 for i,k in enumerate(('index','middle','ringFinger','little')):
  q=local(k);b=q[:128].reshape(16,8,3)
  oldc=b.mean(1);r=b-oldc[:,None]
  # Place MCPs on an arc, stagger the PIP and DIP and scale the distal pad separately.
  y0,z0,spread,L,depth,dorsal=[(7.05,3.33,1.06,8.02,.82,.10),(7.41,1.11,.23,8.72,.96,.24),(7.12,-1.08,-.55,8.19,1.32,.12),(6.55,-3.21,-1.22,6.76,1.68,-.22)][i]
  def path(a):
   return np.stack([dorsal-depth*(.25*a+.75*a**2.27),y0+a*L,z0+spread*(.68*a+.32*a**1.4)],axis=-1)
  ts=np.array([0,.081,.172,.233,.308,.385,.44,.478,.531,.611,.674,.712,.77,.852,.919,.974])
  def coords(a):
   T=unit(path(a+.001)-path(np.maximum(0,a-.001)))
   R=unit(np.cross([1.,0,0],T))
   B=unit(np.cross(T,R))
   return B,T,R
  B,T,R=coords(ts)
  # Oval phalanges, more width at the knuckles and more pad on the palmar side.
  sizes=np.array([.74,.81,.85,.84,.83,.817,.829,.902,.853,.783,.739,.775,.738,.698,.638,.425])*[1.,1.021,.98,.872][i]
  ang=np.arange(8)*np.pi/4;d=np.sin(ang);wide=-s*np.cos(ang)
  def col(a):return a[:,None,None]
  b[:]=path(ts)[:,None]+col(sizes)*(B[:,None]*(d*np.where(d>0,.848,1.04))[None,:,None]+R[:,None]*wide[None,:,None])
  q[128]=path(0.)-.12*T[0];q[129]=path(1.)
  for lo,hi in [(130,196),(196,214)]:
   a=q[lo:hi];u=np.maximum(0,(a[:,1]-oldc[0,1])/(oldc[6,1]-oldc[0,1]))*ts[6]
   c=np.stack([np.interp(u,ts,j) for j in oldc.T],axis=1)
   p=path(u);p[:,1]=y0+(a[:,1]-oldc[0,1])*[1.03,1.,.97,.87][i]
   a[:]=p+(a-c)*[1.08,0,(.946 if i!=3 else .93) if lo==130 else .968]
  # Bed the nail against the dorsal surface. Compact end rings instead of coincident poles.
  a=np.repeat([.786,.819,.923,.949],4)
  Rn=np.tile([0,-s*.4,0,s*.4],4)*np.repeat([.28,1,1,.34],4)*sizes[7]
  Hn=np.tile([-.13,-.067,.052,-.067],4)-np.repeat([.055,0,0,.099],4)
  B1,T1,R1=coords(a)
  q[214:]=path(a)+B1*(np.interp(a,ts,sizes)*.848+Hn)[:,None]+R1*Rn[:,None]
  put(k,q)
 # Rotate thumb away from palm, preserving the sleeve and base.
 q=local('thumb');x,y,z=q.T
 a=soft((y-2.5)/6)
 z+=a*1.1
 x+=a*1.46
 y+=a*1.22
 tc=q[:128].reshape(16,8,3)
 ctr=tc.mean(1);T=unit([-.21,1.,.125]);R=unit(np.cross([1.,0,0],T));B=unit(np.cross(T,R))
 for j,u,d in [(10,.0,1.01),(11,.4,.97),(12,.85,.94),(13,1.38,.86),(14,1.87,.72),(15,2.22,.46)]:
  ang=np.arange(8)*np.pi/4
  tc[j]=ctr[10]+T*u+d*(-s*R*np.cos(ang)[:,None]+.94*B*np.sin(ang)[:,None])
 q[129]=ctr[10]+T*2.38
 put('thumb',q)

def leg(s):
 tag=sideKey(s);t=v[part('trousers'+tag)]
 a=t[:1176].reshape(42,28,3);old=a.copy()
 mid=a.mean(1);y=mid[:,1,None];r=a-mid[:,None]
 phi=np.arctan2(s*r[:,:,0],r[:,:,2])
 x,z=np.sin(phi),np.cos(phi)
 def lobe(w,m=0):return np.exp((np.cos(phi-m)-1)*2/w**2)
 def p(vals):return spline([35,37.8,40.2,43.7,46.,48.5,51.7,55,59,64,68],vals)(np.clip(y,35,68))
 # Taper a single thigh mass into the top edge of the knee, flatten the shin below.
 rx=p([7.35,7.48,6.99,6.52,6.99,7.32,7.72,8.42,9.49,10.41,10.94])
 front=p([7.17,7.54,7.9,8.65,9.61,10.21,10.52,10.88,11.98,12.85,13.25])
 back=p([-8.29,-8.05,-7.76,-6.99,-6.46,-6.69,-7.73,-8.96,-10.02,-10.56,-11.13])
 # Patella under cloth, tibial taper, medial teardrop and lateral condyle.
 relief=1.07*lobe(.457)*G(y-.53*x,47.55,3.54)-.26*lobe(.53)*G(y,51.72,2.03)
 relief+=.54*lobe(.42,-.77)*G(y,53.0,4.2)+.38*lobe(.61,1.08)*G(y,55.8,5.65)
 relief+=.43*lobe(.37,1.28)*G(y,47.64,2.5)+.28*lobe(.38,-1.49)*G(y,46.2,2.57)
 relief+=.29*lobe(.32,-.25)*G(y,41.3,3.95)
 # Diagonal folds behind and beside the joint. Suppress horizontal tube bands.
 relief+=x*x*(.49*G(y+z*3.2-.64*x,42.8,1.57)-.52*G(y+z*3.2-.64*x,44.77,1.35))
 relief+=x*x*(.48*G(y-z*3.1+x,50.2,1.6)-.32*G(y-z*3.1+x,52.13,1.64))
 relief+=lobe(.78,np.pi)*(.53*G(y+2.77*x,45.2,1.57)-.73*G(y+2.77*x,47.6,1.38)+.37*G(y-3.12*x,49.3,1.86))
 target=a.copy()
 target[:,:,0]=mid[:,0,None]+s*x*(rx+relief+.47*z*z*G(y,47.5,5.5))
 target[:,:,2]=.5*(front+back)+z*(.5*(front-back)+relief+.62*x*x*G(y,47,5))
 d=(target-old)*(soft((y-35.4)/2.74)*soft((67-y)/8.1))[:,:,None]
 a+=d
 # Re-seat the bottom two loops under the elastic welt, concentric with the sock.
 for j,rad in [(0,6.84),(1,7.02)]:
  a[j,:,0]=s*(14.10+rad*x[j]);a[j,:,2]=-.60+rad*z[j]
 a[2,:,0]+=s*.51
 a[2,:,2]-=.23*np.maximum(z[2],0)**2
 # Reseat both cord rows on actual outside surface and retain their thickness.
 for start,offset in [(1176,-.69),(1282,.69)]:
  r=t[start:start+104].reshape(26,4,3)
  for j in range(26):
   ring=r[j];centre=ring.mean(0);h=centre[1]
   if h>=68.3:continue
   p=np.array([[np.interp(h,a[:,l,1],a[:,l,k]) for k in (0,2)] for l in range(28)])
   z0=p[:,1].mean()+offset;u=p[s*p[:,0]>s*p[:,0].mean()]
   u=u[u[:,1].argsort()]
   x0=np.interp(z0,u[:,1],u[:,0])+s*.045
   ring+=np.array([x0-centre[0],0,z0-centre[2]])*soft((68.3-h)/4)
  t[start+104]=r[0].mean(0);t[start+105]=r[-1].mean(0)
if __name__=='__main__':
 for s in [-1,1]:arm(s);hand(s);leg(s)
 np.save(H/'design.npy',v)

