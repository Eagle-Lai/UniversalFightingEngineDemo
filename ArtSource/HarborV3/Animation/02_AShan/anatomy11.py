from skin import *
from scipy.interpolate import PchipInterpolator as curve
H=D/'Anatomy11'
v=np.load(H/'Original.npy')
def unit(q):return q/np.maximum(np.linalg.norm(q,axis=-1,keepdims=True),1.e-10)
def G(t,m,s):return np.exp(-((t-m)/s)**2)
def smooth(t):
 t=np.clip(t,0,1);return t*t*(3-2*t)
def drawarm(side,sign):
 q=v[part('arm'+side)].reshape(36,24,3)
 A,E,W=[P[names.index(n+side)] for n in ('shoulder','elbow','wrist')]
 u=unit(E-A);d=unit(W-E)
 # Local planes following the humerus and the forearm in the neutral mesh.
 h=np.linalg.norm(q.mean(1)-E,axis=1)*np.sign(np.arange(36)-19)
 h[19]=0
 T=unit(u+(d-u)*smooth((h[:,None]+5.)/10))
 outer=unit(np.cross([0,0,sign],T));front=unit(np.cross(T,outer))*sign
 C=E+h[:,None]*np.where((h<0)[:,None],u,d)
 delta=q-q.mean(axis=1)[:,None]
 ang=np.arctan2((delta*outer[:,None]).sum(2),(delta*front[:,None]).sum(2))
 # Use the same meridians for both sides; avoid inherited elliptical distortion.
 baseAngle=-sign*np.arange(24)*np.pi/12
 ang=baseAngle[None,:]+.16*np.sin(ang-baseAngle[None,:])
 f=np.cos(ang);s=np.sin(ang);h=h[:,None]
 knots=[-36.1,-34.4,-32.7,-30.1,-28.4,-26.6,-24.9,-23.2,-20.6,-18.9,-17.1,-15.4,-13.7,-11.1,-9.4,-7.7,-5.9,-4.2,-1.6,0,1.7,3.3,4.9,7.3,8.8,10.4,12.,13.6,16.,17.6,19.2,20.8,22.4,24.7,26.3,27.9]
 # Medial and lateral extents, anterior and posterior contours, cm.
 lat=curve(knots,[.5,5,6.4,7.4,7.52,7.57,7.39,7.07,6.33,5.92,5.25,5.05,4.99,4.74,4.48,4.21,3.99,3.91,4.15,4.24,4.10,4.10,4.24,4.49,4.54,4.49,4.32,4.12,3.82,3.57,3.34,3.16,3.01,2.94,2.8,2.6])(h)
 ant=curve(knots,[.55,4.8,6.2,7.1,7.25,7.14,6.77,6.41,5.85,5.66,5.70,5.83,5.93,5.65,5.20,4.60,4.04,3.69,3.39,3.29,3.68,4.13,4.47,4.70,4.70,4.52,4.31,4.08,3.79,3.56,3.33,3.10,2.87,2.60,2.42,2.32])(h)
 post=curve(knots,[.55,4.8,6.25,7.28,7.47,7.47,7.25,6.92,6.37,6.18,6.06,5.92,5.73,5.23,4.87,4.48,4.15,3.94,4.02,4.38,4.36,4.21,4.07,3.95,3.87,3.77,3.61,3.46,3.24,3.06,2.89,2.75,2.58,2.48,2.4,2.35])(h)
 def arc(a,w):return np.exp((np.cos(ang-np.deg2rad(a))-1)/(w*w*.5))
 # Deltoid lobes taper into the humeral tuberosity, with a flatter medial armpit.
 shape=.44*arc(88,.58)*G(h,-24.2,6.5)+.28*arc(36,.52)*G(h,-24,5.6)-.38*arc(53,.32)*G(h,-19,4.6)
 shape+=-.16*arc(-88,.72)*G(h,-24,5.4)-.17*arc(96,.53)*G(h,-15.9,2.8)
 # Anterior spindle, lateral brachialis, posterior triceps heads and tendon.
 shape+=.67*arc(5,.59)*G(h,-13.1,6.0)-.54*arc(49,.32)*G(h,-11,5.9)
 shape+=.5*arc(86,.46)*G(h,-9.3,4.8)+.64*arc(138,.52)*G(h,-16,6.3)
 shape+=.34*arc(-152,.48)*G(h,-15,6.9)-.28*arc(176,.31)*G(h,-8.4,4.2)
 shape-=.33*arc(-55,.25)*G(h,-9,5.3)
 # Bony elbow: offset epicondyles, point of ulna, cubital fossa.
 shape+=.52*arc(-96,.36)*G(h,-.9,1.94)+.38*arc(97,.38)*G(h,-1.34,2.03)
 shape+=.68*arc(-163,.45)*G(h,.32,2.0)-.27*arc(-129,.31)*G(h,-2.5,2.05)
 shape+=.52*arc(-13,.88)*G(h,-2,5.3)-.24*arc(-18,.72)*G(h,-.05,1.22)
 shape+=.39*arc(-11,.81)*G(h,3.4,3.1)+.21*arc(-9,.28)*G(h,-3,2.9)
 # Brachioradialis sweeps forward. Offset extensor and flexor masses, subcutaneous ulnar edge.
 shape+=.85*arc(75-.96*h,.49)*G(h,4.1,8.3)+.37*arc(124-1.8*h,.46)*G(h,8.4,6.2)
 shape+=.46*arc(-46-1.6*h,.63)*G(h,6.1,5.1)-.24*arc(31-.9*h,.27)*G(h,6.3,7.4)
 shape+=.23*arc(-142,.25)*G(h,10,8.8)-.17*arc(-115,.32)*G(h,11,9)
 shape+=.15*(arc(-20,.18)+arc(14,.2))*G(h,18,6.)
 X=s*(lat+shape)+.21*G(h,-23.,6)+.22*G(h,4.2,5.5)
 Z=f*(np.where(f>=0,ant,post)+shape)
 Y=.34*s*G(h,-1.,3)+.56*f*G(h,-20,5)+.23*G(h,.5,2)*arc(-166,.52)
 target=C[:,None]+X[:,:,None]*outer[:,None]+Z[:,:,None]*front[:,None]+Y[:,:,None]*T[:,None]
 fade=smooth((h+34)/8)*smooth((26-h)/6)
 q+=fade[:,:,None]*(target-q)
def leg(side,sign):
 q=v[part('trousers'+side)];a=q[:1176].reshape(42,28,3)
 c=a.mean(1);r=a-c[:,None];t=c[:,1,None]
 phi=np.arctan2(r[:,:,0]*sign,r[:,:,2]);s=np.sin(phi);f=np.cos(phi)
 def R(kn):return curve([35,36.2,39,42,44.5,47,49,52,55,58,61,66],kn)(np.clip(t,35,66))
 rx=R([7.4,7.45,7.49,7.31,7.15,7.35,7.66,8.14,8.67,9.35,10.2,11])
 front=R([7.1,7.54,8.1,8.72,9.24,10.21,10.78,10.92,11.19,11.9,12.57,13.3])
 back=R([-8,-8.2,-8.12,-7.91,-7,-6.34,-7.25,-8.19,-9.02,-9.66,-10.28,-10.75])
 crease=(.32*G(t+f*2.3,41.4,1.52)-.29*G(t+f*2.3,43.2,1.34)+.23*G(t-f*2.8,50.6,1.68))*s**2
 crease+=.35*G(t-1.4*s,45.6,1.8)*np.maximum(-f,0)**2-.27*G(t+1.4*s,48.9,1.4)*np.maximum(-f,0)**3
 target=a.copy()
 target[:,:,0]=c[:,0,None]+sign*s*(rx+crease)
 target[:,:,2]=.5*(front+back)+f*(.5*(front-back)+crease)+.38*np.maximum(f,0)**4*G(t,47.1,2.9)
 diff=(target-a)*(smooth((t-35)/3.1)*smooth((63-t)/6))[:,:,None]
 diff*=1-(.85*np.maximum(-f,0)**2*G(t,46,7))[:,:,None]
 diff[:,:,2]+=.49*np.maximum(-f,0)**3*G(t,59,3.7)
 a+=diff
 # Side stitching follows the same neutral cloth.
 for u in q[1176:]:
  nearest=np.argmin(((u[None,None,:]-(a-diff))**2).sum(-1),axis=1)
  for coord in (0,2):u[coord]+=np.interp(u[1],t.ravel(),diff[np.arange(42),nearest,coord])
def hand(side,sign):
 q=v[part('glove'+side)]
 palm=P[names.index('palm'+side)]
 q[:44,0]-=sign*.32*G(q[:44,1],80.6,2.8)*np.clip((q[:44,0]-palm[0])*(-sign)/2,0,1)
 for key,scale in zip(['index','middle','ringFinger','little','thumb'],[1.09,1.1,1.06,.99,1.0]):
  pts=v[part(key+side)]
  a=pts[:128].reshape(16,8,3);center=a.mean(1);r=a-center[:,None]
  rad=np.array([.95,.96,.99,1.,1.01,1.02,1.04,1.12,1.08,.99,.98,1.04,1.,.97,.86,2.72])[:,None,None]
  if key=='thumb':rad=np.array([1,1,1.02,1.02,1.03,1.02,1.03,1.02,1.01,1.,1.06,1.03,1.,.97,1.,1.6])[:,None,None]
  a[:]=center[:,None]+r*scale*rad
  # Different distal widths and pad depths; redistribute the last rings across a rounded pad.
  if key!='thumb':
   tangent=unit(center[14]-center[11]);lateral=unit(np.cross(tangent,[sign,0,0]));back=unit(np.cross(lateral,tangent))
   amount={'index':.37,'middle':.10,'ringFinger':-.12,'little':-.42}[key]
   for row in range(8,16):
    a[row]+=tangent*amount*smooth((row-7)/7)
   pad=center[14]+amount*tangent
   for row,off,sz in [(13,-.36,.71),(14,.02,.628),(15,.427,.395)]:
    sidevec=r[row]-np.outer(r[row]@tangent,tangent)
    a[row]=pad+off*tangent+unit(sidevec)*scale*sz
   pts[129]=pad+.59*tangent
   pts[214:]+=amount*tangent-.19*tangent+(scale-1)*.57*back
   continue
  # Round the fingertip, preserve the nail and digit pad with it.
  axis=unit(center[15]-center[13])
  a[15]-=.12*axis
  pts[129]+=.02*axis


for side,sign in [('_R',-1),('_L',1)]:
 drawarm(side,sign);hand(side,sign);leg(side,sign)
np.save(H/'Study.npy',v)
