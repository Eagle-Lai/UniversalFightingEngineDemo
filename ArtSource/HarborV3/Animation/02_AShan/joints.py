from skin import *
from scipy.spatial.transform import Rotation as R
src=D/'BeforeJoint05'
z=np.load(src/'keys.npz');pos=z['pos'];mat=z['mat'];data=z['data']
v=bind['points'][0].astype(float)
weights=json.load(open(src/'weights.json'))
def length(v):return np.linalg.norm(v,axis=-1,keepdims=True)
def unit(v):return v/np.maximum(length(v),1e-9)
def gauss(q,r):return np.exp(-(q/r)**2)
def dot(x,y):return np.sum(x*y,axis=-1,keepdims=True)
def rot(Ri,x):return np.einsum('nij,nj->ni',Ri,x)
def trans(Ri,x):return np.einsum('nji,nj->ni',Ri,x)
def local(k):
 j=names.index(k);p=names.index(skeleton[k][0]);data[:,j,:3]=trans(mat[:,p],pos[:,j]-pos[:,p])
 r=R.from_matrix(mat[:,p].transpose(0,2,1)@mat[:,j]).as_euler('xyz')
 for row in rows:
  h=row['start'];m=h+row['total']+3;r[h:m]=np.unwrap(r[h:m],axis=0)
 data[:,j,3:]=np.rad2deg(r)
skeleton=json.load(open(base/'skeleton.json'))
for g,s in [(1,'_L'),(-1,'_R')]:
 for arm in [True,False]:
  keys=('shoulder','elbow','wrist') if arm else ('hip','knee','ankle')
  a,j,b=[names.index(x+s) for x in keys];aux=names.index(keys[1]+'Cushion'+s)
  # True hinge frame including each side's natural carrying angle.
  hi,lo=unit(P[a]-P[j]),unit(P[b]-P[j]);axis=unit(lo-hi);outer=-unit(hi+lo);across=np.cross(axis,outer)
  k=('arm' if arm else 'trousers')+s
  q=v[part(k)];u=q-P[j];h=u@axis;rad=u-h[:,None]*axis
  side=rad@across;depth=rad@outer;f=depth/length(rad).ravel().clip(.1)
  front=np.clip(f,0,1);back=np.clip(-f,0,1)
  if arm:
   # Extensor ridge and olecranon, epicondyles, antecubital fold, forearm taper.
   change=front**3*(1.40*gauss(h-.4,2.96)-.24*gauss(h+4.3,2.8)-.30*gauss(h-4.8,2.4))
   change+=back**2*(1.42*gauss(h+.15,1.7)-.25*gauss(h+4,2.9)-.34*gauss(h-4,2.6))
   taper=1-.135*gauss(h+3.6,3.5)-.12*gauss(h-3.6,2.7)+.075*gauss(h+.3,1.9)
   # Keep upper arm and forearm bellies flatter on the extensor side.
   rad*=1-(.055*gauss(h+8,5)+.05*gauss(h-6,3.5))[:,None]
  else:
   # Cloth stretched across the patella, fold beneath, angled popliteal crease.
   change=front**2*(2.12*gauss(h+.75,3.65)-1.12*gauss(h-4.4,1.85)-.92*gauss(h+5.2,2.6))
   change+=back**2*(1.78*gauss(h+.22*side,2.05)-.34*gauss(h-3,1.85))
   taper=1-.12*gauss(h-.12*side,5.7)-.07*gauss(h-5,2.8)-.075*gauss(h+4,2.75)
   rad*=1-(.112*gauss(h-5.3,4.6))[:,None]
  initial=q.copy()
  q[:]=P[j]+h[:,None]*axis+rad+change[:,None]*outer+((taper-1)*side)[:,None]*across
  if not arm:
   q[:]=initial+(q-initial)*np.clip((h+9)/3,0,1)[:,None]
   # Shallow diagonal tension folds on each side of the trouser, including side seams.
   q[:]+=unit(rad)*((.47*gauss(h+4.6-.28*depth,1.32)-.37*gauss(h+3.1-.28*depth,1.04)+.34*gauss(h-4.1+.32*depth,1.2))*(1-f*f))[:,None]
  # Elbow pole turned toward the floor, keeping hands, lamps and fingers in world space.
  if arm:
   d=unit(pos[:,b]-pos[:,a]);old=pos[:,j]-pos[:,a];normal=unit(old-d*dot(d,old))
   target=np.array([g*13.,-59.,-23.]);target=unit(target-d*dot(d,target))
   angle=np.arctan2(dot(d,np.cross(normal,target)),dot(normal,target))
   blend=np.clip((d[:,2:3]-.38)/.38,0,1)*np.clip((pos[:,b,1:2]-pos[:,a,1:2]+25)/24,0,1)
   # Taper pole rotation on the inside of low guards, with a three-frame lead and tail.
   probe=np.load(D/'Joint05.npz');warnings=probe['metrics'][:,probe['labels'].tolist().index('arm'+s+'low/pouch')]>0
   for row in rows:
    start=row['start'];end=start+row['total']+3
    for x in np.flatnonzero(warnings[start:end]):
     distance=np.abs(np.arange(end-start)-x)
     blend[start:end,0]=np.minimum(blend[start:end,0],np.clip((distance-2)/4,0,1))
   delta=R.from_rotvec(d*np.clip(angle,-.56,.56)*blend*.84).as_matrix()
   for key in [a,j,aux,names.index('flex'+s),names.index('twist'+s)]:
    pos[:,key]=pos[:,a]+rot(delta,pos[:,key]-pos[:,a]);mat[:,key]=delta@mat[:,key]
   # Share the roll with the wrist twist helper.
   tw=names.index('twist'+s)
   mat[:,tw]=(R.from_matrix(mat[:,j])*R.from_rotvec((R.from_matrix(mat[:,j]).inv()*R.from_matrix(mat[:,b])).as_rotvec()*.53)).as_matrix()
   for key in ['shoulder','elbow','wrist','flex','twist']:local(key+s)
  bend=np.arccos(np.clip(dot(unit(pos[:,j]-pos[:,a]),unit(pos[:,b]-pos[:,j])),-1,1))
  pos[:,aux]+=rot(mat[:,aux],np.broadcast_to(outer,(len(pos),3)))*np.sin(.5*bend)**2*(.64 if arm else .58)
  local(keys[1]+'Cushion'+s)
np.save(D/'sculpt.npy',v)
np.savez(D/'keys.npz',data=data,pos=pos,mat=mat,names=names)

