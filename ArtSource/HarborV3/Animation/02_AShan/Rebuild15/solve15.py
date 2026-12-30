from score15 import *
from scipy.spatial.transform import Rotation as R
import sys
assert json.load(open(D/'Cleared.json'))['ClearLibrary.ma']['after']==0
sk=json.load(open(D/'skeleton.json'));names=list(sk);P={k:np.array(a[1],float)for k,a in sk.items()}
def norm(q):return np.linalg.norm(q,axis=-1,keepdims=True)
def unit(q):return q/np.maximum(norm(q),1.e-10)
def dot(a,b):return np.sum(a*b,axis=-1,keepdims=True)
def basis(a,f):
 x=unit(a);z=unit(np.cross(x,f));return R.from_matrix(np.stack((x,np.cross(z,x),z),axis=-1))
def blend(a,b,w):return a*R.from_rotvec((a.inv()*b).as_rotvec()*np.asarray(w).reshape(-1,1))
def swing(a,b):
 u=unit(a);v=unit(b)
 return R.from_quat(np.column_stack([np.cross(u,v),1+dot(u,v)]))
def generate(review=False):
 if review:
  # 60 Hz straight reference -> release -> high guard -> reach -> release. Both endpoint samples are bind.
  X=np.zeros((121,33))
  t=np.arange(121)
  active=np.array([bell(i,16,44,110) for i in t])
  arc=np.array([bell(i,20,53,108) for i in t]);push=np.array([bell(i,54,68,85)for i in t])
  X[:,1]=.6*active;X[:,4]=-6*active+18*push
  for j,s in enumerate(['_L','_R']):
   X[:,19+j*3:22+j*3]=P['ankle'+s]
   X[:,27+j]=active*(.5+.2*j)
 else:X=build()
 N=len(X)
 zero=np.zeros(N)
 def vec(x,y,z):return np.stack((x+zero,y+zero,z+zero),1)
 def r3(x=0,y=0,z=0):return R.from_euler('xyz',vec(x,y,z),degrees=True)
 def axis(a,d):return R.from_rotvec(np.deg2rad(np.asarray(d)).reshape(-1,1)*unit(a))
 side,low,dz,lean,yaw,tilt,travel,rise,turn,flip,drop,shock,aim=X[:,:13].T
 footLift=np.maximum(X[:,20],X[:,23])-9
 pitch=-np.clip((footLift-27)*.30,0,22)
 pelvis=r3(pitch,yaw*.27,tilt*.13)
 hip=vec(side,P["pelvis"][1]-low,dz-low*.32)
 for j,s in enumerate(['_L','_R']):
  a=hip+pelvis.apply(P['hip'+s]-P['pelvis'])
  d=a-X[:,19+j*3:22+j*3]
  limit=(norm(P['hip'+s]-P['knee'+s])+norm(P['ankle'+s]-P['knee'+s]))[0]-(.001 if review else .25)
  # Cap the rise on a planted foot. Maintain full length in each leg.
  grounded=(X[:,20+j*3]<9.05)
  height=np.sqrt(np.maximum(1,limit**2-(d[:,0]**2+d[:,2]**2)))
  hip[:,1]-=np.where(grounded,np.maximum(d[:,1]-height,0),0)
 W={};Q={};trans={};local={}
 def put(k,rot=None,p=None,world=False):
  pa=sk[k][0];parent=Q.get(pa,r3());origin=W.get(pa,vec(0,0,0))
  if rot is None:rot=r3()
  Q[k]=rot if world else parent*rot;local[k]=parent.inv()*Q[k]
  trans[k]=parent.inv().apply(p-origin) if p is not None else P[k]-P.get(pa,0)+vec(0,0,0)
  W[k]=origin+parent.apply(trans[k])
 put('root');put('pelvis',pelvis,hip)
 put('spine',r3(.53*lean-.88*pitch,.36*yaw,.5*tilt));put('chest',r3(.47*lean,.37*yaw,.37*tilt))
 put('neck',r3(-lean*.33,-.28*yaw));put('head',r3(-lean*.42-shock*7,-.5*yaw,-tilt*.54))
 put('hood',r3(-shock*2.5))
 if 'jaw' in names:put('jaw',r3(6*shock))
 shift=vec(0,footLift*.135+np.maximum(low-14,0)*.22+np.clip((np.maximum(X[:,21],X[:,24])-24)*.20,0,6),(0.999+.4*active if review else 3.25)+footLift*.028+np.maximum(low-17,0)*.095)
 put('pouch',r3(-footLift*.05),W['spine']+Q['spine'].apply(P['pouch']-P['spine']+shift))
 for j,s in enumerate(['_L','_R']):
  g=1-2*j
  put('clavicle'+s);put('lens'+s,r3(-aim*4));put('zip'+s,r3(lean*.22,0,yaw*.34))
  for arm in [True,False]:
   a,e,w=[n+s for n in (('shoulder','elbow','wrist')if arm else('hip','knee','ankle'))]
   parent=sk[a][0];o=W[parent]+Q[parent].apply(P[a]-P[parent])
   u=P[e]-P[a];v=P[w]-P[e];l=norm(u);m=norm(v);t0=unit(u)
   if review and arm:
    # Analytic hinge in the anatomical bend plane, no wrist attraction or hyperflex.
    h0=vec(0,0,1);ax=unit(np.cross(u,h0))
    up=(34+6*j)*active+(53 if j else 0)*push
    elbow=(65+8*j)*arc-(58 if j else 0)*push
    qa=r3(0,g*7*active,g*3*active)*axis(ax,up)
    qb=qa*axis(ax,elbow)
   else:
    f=(13 if arm else 19)+3*j
    goal=X[:,f:f+3].copy()
    d=goal-o;distance=norm(d)
    if arm:
     # Smooth reaches, no frame-wide plateau when wrist passes either physical limit.
     near=38.8+3.1*np.logaddexp(0,(distance-38.8)/3.1)
     L=55.94-1.58*np.logaddexp(0,(55.94-near)/1.58)
    else:L=np.clip(distance,44.,l+m-(.001 if review else .12))
    d=unit(d)
    if arm:
     reach=X[:,31+j];pole=vec(g*(.58+reach*.52),-1+reach*.88,-.12+reach*1.13)
    else:pole=np.cross(vec(-1,0,g*.12),d)+vec(g*.095,0,0)
    pole=unit(pole-dot(d,pole)*d)
    z=(l*l-m*m+L**2)/(2*L)
    first=d*z+pole*np.sqrt(np.maximum(l*l-z*z,0));last=d*L-first
    if arm:
     qa=basis(first,last)*basis(u,[0,0,1]).inv()
     qb=basis(last,-first)*basis(v,[0,0,1]).inv()
    else:
     qa=basis(first,last)*basis(u,v).inv()
     qb=basis(last,first)*basis(v,u).inv()
     if review:
      qa=blend(r3(),qa,active);qb=blend(r3(),qb,active)
   put(a,qa,world=True);put(e,qb,world=True)
   if not arm:
    put('hipCushion'+s,blend(Q[parent],qa,.52),world=True)
    put('kneeCushion'+s,blend(qa,qb,.5),world=True)
    ank=r3(X[:,25+j]-np.clip((X[:,20+3*j]-33)*.57,0,42),g*(active*2 if review else 5.5),0)
    delta=(qb.inv()*ank).as_rotvec()
    lim=np.deg2rad(46+35*np.clip((18-X[:,20+j*3])/9,0,1))[:,None]
    ank=qb*R.from_rotvec(delta*np.minimum(1,lim/np.maximum(1.e-8,norm(delta))))
    put(w,ank,world=True)
    put('toe'+s)
    continue
   put('elbowCushion'+s,blend(qa,qb,.5),world=True)
   put('flex'+s)
   # Supination is around the actual ulna axis. The wrist cannot pull the forearm out of line.
   twist=(g*(16*active if review else 17+X[:,29+j]*48))
   hand=qb*axis(t0,twist)
   if j==1 and not review:
    hand=blend(hand,swing(hand.apply(t0),vec(0,0,1))*hand,aim)
   put(w,hand,world=True)
   put('twist'+s,qb*axis(t0,.63*twist),world=True);put('palm'+s)
   radial=unit(P['lamp'+s]-P['wrist'+s]);radial=unit(radial-dot(radial,t0)*t0)
   for digit in ['index','middle','ringFinger','little','thumb']:
    for m0,h0 in enumerate([32,52,39]):
     ax=unit(np.cross(t0,-radial))
     if digit=='thumb':
      ax=unit(np.cross(P['thumb3'+s]-P['thumb1'+s],t0-radial*.38));h0=[14,17,12][m0]
     put(digit+str(m0+1)+s,axis(ax,X[:,27+j]*h0))
 for k in names:
  if k not in Q:put(k)
 pivot=W['pelvis'];body=r3(flip,turn)
 world={k:body.apply(W[k]-pivot)+pivot for k in names}
 floor=np.minimum.reduce([world[k][:,1]-r0 for k,r0 in [('head',21),('chest',16),('pelvis',13),('knee_L',7),('knee_R',7),('heel_L',0),('heel_R',0),('ball_L',0),('ball_R',0),('wrist_L',6),('wrist_R',6),('elbow_L',6),('elbow_R',6)]])
 shift=vec(0,rise-np.minimum(floor,0)-drop*np.maximum(floor,0),travel)
 if not review:
  for r in rows:
   if r['id'] not in ('AX1','BX1'):continue
   f=r['start']
   for u0 in range(1,r['total']):
    t=f+u0;k='heel_R' if u0<r['total']/2 else 'heel_L'
    shift[t]+=shift[t-1]+world[k][t-1]-world[k][t]
 trans['root']=world['root']+shift;local['root']=body
 mat=np.stack([(body*Q[k]).as_matrix()for k in names],1);pos=np.stack([world[k]+shift for k in names],1)
 def angle(k):
  if k=='root':return vec(flip,turn,0)
  val=local[k].as_euler('xyz')
  if review:val=np.unwrap(val,axis=0)
  else:
   for r in rows:
    i=r['start'];end=i+r['total']+3;val[i:end]=np.unwrap(val[i:end],axis=0)
  return np.rad2deg(val)
 data=np.stack([np.column_stack([trans[k],angle(k)])for k in names],1)
 assert np.isfinite(data).all()
 if review:
  print('review ref',np.max(abs(pos[0]-np.array(list(P.values())))))
  np.savez(D/'StressKeys08.npz',rows=data,joints=['J_'+k for k in names],mat=mat,pos=pos)
 else:
  for r in rows:
   f=r['start'];h=f+r['total']
   for q in [pos,mat,data]:q[h:h+3]=q[h-1];q[f-1]=q[f]
  np.savez(D/'keys.npz',names=names,data=data,pos=pos,mat=mat)
if __name__=='__main__':generate();generate(True)
