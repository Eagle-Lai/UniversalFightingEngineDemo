from list02 import *
import numpy as np, math
from math import sin,cos,pi
from scipy.spatial.transform import Rotation as R
base=D.parents[1]/'Rigging'/D.name
skeleton=json.load(open(base/'skeleton.json'));names=list(skeleton)
P={k:np.array(v[1]) for k,v in skeleton.items()}
# Each score specifies the driving limb and line of attack in chronological order.
score=dict(zip(['A%02d'%i for i in range(1,19)],'l r D f g K l u U f h s l R D n j H'.split()))
score.update(zip(['B%02d'%i for i in range(1,19)],'r l R g N K r e b f h S L E d N k H'.split()))
score.update(zip(map(str,range(23,59)),'L e D g N H l R E f n K p p p R D s v E D g U B U l a K t t L R d n K H'.split()))
score.update(zip(map(str,range(61,89)),'p R g b E N r f v e g D U N d L h a aR fg lE L lRl fgf rLrL kKk plRlb EeRkEN'.split()))
score.update({'21':'t','22':'t','B38':'R'})
def clamp(x):return min(1.,max(0.,x))
def sm(x):
 x=clamp(x);return x*x*(3-2*x)
def pulse(t,a,b,c):return sm((t-a)/max(.01,b-a)) if t<=b else sm((c-t)/max(.01,c-b))
def pose(r,t):
 i=r['id'];L=r['total'];q=(t-1)/(L-1);phase=q*pi*2;hits=r['at']
 B=float(i.startswith('B') or i=='60')
 if i in ('59','60'):B=sm((t-2)/10) if i=='59' else 1-sm((t-2)/10)
 stance=1-2*B
 low=9+4*B;yaw=-20*stance;lean=7+8*B;tilt=side=dz=travel=rise=flip=turn=air=drop=0
 hands=np.array([[25.,131,39],[-26,136,26]])*(1-B)+np.array([[27.,124,24],[-21,127,42]])*B
 feet=np.array([[15.,9,14*stance],[-15.,9,-14*stance]])
 rolls=[0.,0.];curl=[.52+.27*B,.68];aim=0;shock=0
 def hand(j,v,w):
  hands[j]+=w*(np.array(v)-hands[j])
 def foot(j,v,w):
  feet[j]+=w*(np.array(v)-feet[j])
 if i[1:2] in ('S','X') and i[0] in 'AB':
  k=int(i[2:]) if 'S' in i else 12+int(i[2:])
  if k<2:
   breath=sin(phase*(1+k));low+=breath*(1.3+1.1*k);yaw+=sin(phase)*4;hands[:,1]-=breath*2;hands[0,2]+=3*sin(phase);side=2*sin(phase)
  if k in (2,3,12):
   speed=(68 if k==12 else 39)*(1 if k!=3 else -1);travel=q*speed
   low+=2.8*cos(2*phase)+(5 if k==12 else 0);lean+=10 if k==12 else 0
   for j in range(2):
    f=(q+.5*j)%1
    feet[j,2]+=speed*((sm(f*2) if f<.5 else 1)-f-.25)
    feet[j,1]+=(16 if k==12 else 7)*sin(pi*min(1,2*f))**2
    hands[j,2]-=sin(2*pi*f)*8
   yaw+=sin(phase)*9
  if k==4:low+=23*sm(2*q);lean+=13*sm(2*q)
  if k in (5,6):
   low+=(13*sin(q*pi)-5*q) if k==5 else (15*sin(q*pi)-5*(1-q))
  if 7<=k<=11:
   air=sin(pi*q)**2 if k<10 else 1-sm(q);rise=air*48;travel=q*{8:69,9:-62,11:33}.get(k,0);feet[:,1]+=air*np.array([22,13]);feet[0,2]+=air*11;hands[:,1]+=air*9;lean+=air*(10 if k==8 else -6)
  if k==13:
   turn=180*sm(q);feet[:,1]+=[7*sin(min(1,2*q)*pi),7*sin(max(0,2*q-1)*pi)];rolls=[-12*sin(pi*q)**2,-12*sin(pi*q)**2]
  if k==14:side=24*sin(pi*q)**2;tilt=-21*sin(pi*q)**2;low+=9*sin(pi*q)**2
 elif i.startswith('S') or i.startswith('V'):
  k=int(i[1:]) if i[0]=='S' else 24;w=pulse(t,0,4,L);shock=w if 2<=k<20 else 0
  if k<4:
   if k%2:low+=21;lean+=10
   hands=np.array([[17.,148.,32.],[-17.,146.,33.]])
   yaw=-8
   if k>=2:lean-=14*w;dz=-7*w;hands[:,2]-=5*w
   else:hands[:,1]+=sin(phase)
  elif k<12:
   m=w*(1 if k%2 else .55);yaw+=m*(27 if k%2 else -18);lean+=m*([-23,-29,-17,-23,27,32,9,17][k-4]);dz=-8*m
   if k<6:hands[:,1]+=13*m
   if k in (10,11):low+=17*m;feet[0,1]+=9*m
   hands[:,0]*=1+.6*m;curl=[.23,.32]
  else:
   h=hits[0] if hits else 0;f=sm(q);a=sin(q*pi)
   if k==24:
    hold=4 if i.endswith('21') else 6
    f=sm((t-hold)/(h-hold));a=sin(pi*f);turn=((-150 if '换' in r['landing'] else 22)*f);travel=-(28+int(i[1:3])*2)*f
    rise=(20 if i.endswith('21') else 48)*a;flip=(-92 if i.endswith(('21','51')) else 92)*f;drop=f
   elif k>=18:
    f=sm(q*1.5) if k<20 else 1 if k<22 else 1-sm(q)
    flip=(91 if k%2 else -92)*f;drop=f;rise=10*sin(pi*f);lean*=1-f
   else:
    rise=[48,37,61,29,17,23][k-12]*a;flip=[-43,-65,-360,-71,25,-24][k-12]*f
    travel=(-58*f if k!=16 else -32*sin(pi*q));tilt=17*a
   feet[:,1]+=[10*a,6*a];hands[:,0]*=1+.48*a;hands[:,1]+=10*a;curl=[.2,.23]
 elif i in ('59','60'):
  feet[0,1]+=9*pulse(t,1,5,10);feet[1,1]+=9*pulse(t,7,11,16)
  sign=1 if i=='59' else -1
  feet[0,2]=14*sign*(1-2*sm((t-1)/9));feet[1,2]=-14*sign*(1-2*sm((t-7)/9));hands[:,1]+=7*sin(pi*q)
 elif i in ('19','20','69','41'):
  w=sin(pi*q)**2;travel={'19':64,'20':-53,'69':-71,'41':-26}[i]*sm(q*1.35);low+=10*w;lean+=(13 if i=='19' else -12)*w
  if i=='41':side=19*pulse(t,1,5,15);tilt=-side
  for j in range(2):feet[j,1]+=10*pulse(q,.4*j,.24+.4*j,.58+.4*j)
 else:
  attacks=score.get(i,'t');isC=i[0]=='C';isE=i[0]=='E'
  if isE:hits=[6];attacks='K' if i=='E52' else 'b'
  if isC:attacks='t'
  if i=='88':hits=hits+[68];attacks+='R'
  k=int(i[-2:]);crouch=(i[0] in 'AB' and 7<=k<=12) or i in ('40','44','61','63','68','71','77','80','84')
  flying='空' in r['input'] or i in ('47','74','75')
  if crouch:low+=21;lean+=10
  if flying:rise=36*sin(pi*q);feet[:,1]+=sin(pi*q)*15
  advance={'38':32,'B38':80.72,'62':69,'87':66,'88':75,'82':-26,'C51':41,'C52':32,'C22':24,'63':42,'50':-15}.get(i,18 if '滑步' in r['body'] else 0)
  travel=advance*sm((t-1)/(37 if i=='88' else max(4,hits[-1]-1)))
  if advance and i!='88':
   for j in range(2):feet[j,1]+=8*pulse(t,1+j*hits[-1]*.38,hits[-1]*(.29+.43*j),hits[-1]*(.62+.4*j))
  if i=='62':low+=15*pulse(t,1,5,13)
  if i=='88':feet[0,1]+=7*pulse(t,67,69,72);feet[1,1]+=7*pulse(t,70,73,75);lean+=14*pulse(t,0,2,7);travel-=22*sm((t-67)/8);yaw+=30*pulse(t,32,40,52)
  if i=='61':low+=7*pulse(t,1,10,27);feet[1,2]-=15*pulse(t,1,10,27);feet[1,1]+=11*(pulse(t,1,5,11)+pulse(t,10,19,28))
  for ix,(code,h) in enumerate(zip(attacks,hits)):
   j=int(code.isupper() or code in 'rpebg');g=1-2*j
   before=hits[ix-1] if ix else 1;after=hits[ix+1] if ix+1<len(hits) else L
   a=max(before,h-7);b=min(after,h+max(5,min(14,(L-h)*.69)))
   w=pulse(t,a,h,b);wind=pulse(t,before,max(before+(h-before)*.48,h-4),h)*min(1,(h-before)/8)
   if isC:w=1-sm((t-h)/10);wind=0
   if not w and not wind:continue
   kick=code in 'fgkKhHsnNSj';el=code in 'eE';down=code in 'dDH';up=code in 'uU'
   yaw+=(-g*(34 if el else 25)*w+g*14*wind);lean+=(-12 if kick else 8)*w-5*wind
   low+=3*wind-3*w;dz+=8*w-5*wind;side-=g*(9 if kick else 3)*w
   hand(j,[g*31,147 if down else 113 if up else 131,25],wind)
   if kick:
    y,z={'f':(16,61),'g':(24,64),'h':(18,51),'s':(12,67),'S':(15,69),'n':(54,27),'N':(62,33),'K':(97,72),'k':(78,74),'j':(67,73),'H':(102,59)}[code]
    foot(j,[g*16,46,23],wind);foot(j,[g*(13+16*('s'==code)),y,z],w)
    if code=='j':foot(1-j,[-g*11,33,48],w)
    if code=='H':foot(j,[g*13,103,54],wind)
    if code in 'sS':feet[j,1]+=6*pulse(t,h,h+7,h+15)
    rolls[j]=-35*w if code in 'nN' else -17*w
    hand(j,[g*43,137,17],w)
    if i=='40':
     low+=19*w;lean+=99*w;side-=g*7*w;tilt+=g*32*w;hand(1-j,[-g*44,33.67,6],w);curl[1-j]=.55-.55*w
   elif code=='p':
    aim=w;hand(1,[-14,129 if i!='35' else 114,65],w);curl[1]=.67-.57*w
    if i=='37':hand(0,[3,120,46],w)
    if i=='36':
     u=pulse(t,1,3,7);hand(1,[-22,146,32],u);re=pulse(t,8,10,17);hand(1,[-23,138,40],re);lean-=6*re;aim*=1-re
   elif code=='a':hand(j,[g*24,126,28],w);yaw-=22*g*w;lean+=9*w
   elif code in 'tbdB':
    for m in range(2):
     y=112 if k==51 else 146 if code in 'dB' else 134
     hand(m,[(1-2*m)*(11 if code=='b' else 18),y,46 if code=='t' else 59],w)
    if isC:yaw+=(-48 if k in (22,52) else 25)*sin(q*pi);low+=8*sin(q*pi)
   else:
    y=150 if up or down else 121 if code in 're' else 135
    hand(j,[g*(10 if el else 14),y,28 if el else 69 if code in 'RL' else 58],w)
    if el:hand(j,[g*9,141,29],w)
    if code=='R' and i in ('88','43','82'):curl[j]=.65-.63*w
    else:curl[j]=.6+.39*w
    hand(1-j,[-g*27,139,24],w)
 if drop:
  hands+=(np.array([[44.,85,6],[-46.,88,7]])-hands)*drop
  feet+=(np.array([[16.,9,0],[-16.,9,0]])-feet)*drop
  low+=(3-low)*drop;lean*=1-drop;yaw*=1-drop;dz*=1-drop
 if i.startswith('C'):
  contact=1-sm((t-5)/max(6,hits[0]-5))
  y,z={'C21':(132,42),'C22':(122,32),'C51':(96,48),'C52':(116,43)}[i]
  for m in (0,1):
   hand(m,[(1-2*m)*(21 if i=='C22' else 17),y+low*.45,z+(-5 if m else 0)],contact)
  curl=[.45,.61]
 if i in ('B01','B03','B07','B08','B09','B13','B38','B06','B18'):
  hands[0,0]=max(27,hands[0,0]);hands[0,2]=max(33,hands[0,2])
 if i in ('C22','C52','55','75'):yaw=max(-32,yaw);hands[:,0]*=1.25
 if i in ('B09','55','75'):hands[:,2]+=7*sin(pi*q)
 if i in ('A17','B04','B12','37','40'):
  hands[1 if i in ('40','A17') else 0,0]+=(-13 if i in ('A17','40') else 12)*sin(pi*q)
 if i=='B10':low-=4;lean-=4
 if i=='B09':yaw=min(24,yaw);hands[0,0]+=6*sin(pi*q)
 if i in ('B05','B06','B16','B18','86','88'):hands[:,0]*=1+.27*sin(pi*q)
 if i in ('B05','B06','B16','B18'):hands[0,1]+=9*sin(pi*q)
 hands[:,1]-=max(0,low-10)*.83
 return [side,low,dz,lean,yaw,tilt,travel,rise,turn,flip,drop,shock,aim,*hands.flatten(),*feet.flatten(),*rolls,*curl]
X=[pose(rows[0],1)]
for r in rows:
 segment=np.array([pose(r,t) for t in range(1,r['total']+1)])
 r['travelCm']=round(float(segment[-1,6]),3)
 X.extend(segment);X.extend([segment[-1]]*3)
X=np.array(X);n=len(X)
# Translate supporting soles against root motion between discrete footfalls.
for row in rows:
 i=row['id'];f=row['start'];L=row['total'];a=X[f:f+L]
 if not row['travelCm'] or 'S' in i or 'X' in i or i.startswith('V') or '空' in row['input']:continue
 travel=a[:,6];dist=75 if i=='88' else travel[-1]
 if abs(dist)<1:continue
 phase=np.clip(travel/dist,0,1)
 if i=='88':phase[38:]=1
 for j in range(2):
  cycle=np.clip((phase-(.39 if (j==1)==(dist>0) else 0))/.61,0,1)
  delta=dist*(cycle*cycle*(3-2*cycle)-phase)
  a[:,21+j*3]+=np.clip(delta,-30,30)
  a[:,20+j*3]=np.maximum(a[:,20+j*3],9+9*np.sin(np.pi*cycle))
 if i=='88':
  for j in range(2):
   cycle=np.clip((np.arange(L)-66-3*j)/5,0,1)
   a[:,21+j*3]+=np.where(np.arange(L)>=66,75-travel-22*cycle*cycle*(3-2*cycle),0)
   a[:,20+j*3]+=6*np.sin(np.pi*cycle)**2
 X[f+L:f+L+3]=a[-1]
side,low,dz,lean,yaw,tilt,travel,rise,turn,flip,drop,shock,aim=X[:,:13].T
footYaw=np.zeros((n,2))
zero=np.zeros(n)
def vec(x,y,z):return np.stack([x+zero,y+zero,z+zero],1)
def rot(x=0,y=0,z=0):return R.from_euler('xyz',vec(x,y,z),degrees=True)
def norm(x):return np.linalg.norm(x,axis=-1,keepdims=True)
def unit(x):return x/np.maximum(norm(x),1e-10)
def basis(a,b):
 x=unit(a);z=unit(np.cross(x,b));return R.from_matrix(np.stack([x,np.cross(z,x),z],axis=-1))
def mix(a,b,f):return a*R.from_rotvec((a.inv()*b).as_rotvec()*np.asarray(f).reshape(-1,1))
def align(a,b):
 u=unit(a);v=unit(b);return R.from_quat(np.column_stack((np.cross(u,v),1+(u*v).sum(1))))
W={};Q={};local={};trans={}
def put(k,rotation=None,pos=None,world=False):
 par=skeleton[k][0];parent=Q.get(par,rot());origin=W.get(par,vec(0,0,0))
 if rotation is None:rotation=rot()
 Q[k]=rotation if world else parent*rotation
 local[k]=parent.inv()*Q[k]
 trans[k]=parent.inv().apply(pos-origin) if pos is not None else P[k]-P.get(par,np.zeros(3))+vec(0,0,0)
 W[k]=origin+parent.apply(trans[k])
put('root')
put('pelvis',rot(-np.clip((np.maximum(X[:,20],X[:,23])-35)*.32,0,23),yaw*.23),vec(side,87.02-low,dz-low*.38))
put('spine',rot(lean*.56+np.clip((np.maximum(X[:,20],X[:,23])-35)*.25,0,18),yaw*.36,tilt*.6));put('chest',rot(lean*.44,yaw*.41,tilt*.4))
put('neck',rot(-lean*.24,-yaw*.28));put('head',rot(-lean*.4-shock*9,-yaw*.5,-tilt*.6))
put('jaw',rot(8*shock));put('hood',rot(-shock*3))
lift=np.maximum(X[:,20],X[:,23])-9
put('pouch',rot(-lift*.065),W['spine']+Q['spine'].apply(P['pouch']-P['spine']+vec(0,lift*.168+np.maximum(low-13,0)*.24+np.clip((np.maximum(X[:,21],X[:,24])-22)*.21,0,7),3.1+lift*.025+np.maximum(low-15,0)*.09)))
z=np.load(base/'poses.npz');verts=z['points'][0];bounds=np.load(base/'02_AShan_mesh.npz')['bounds'];parts=z['names'].tolist()
for j,s in enumerate(['_L','_R']):
 g=1-2*j
 put('clavicle'+s);put('lens'+s,rot(-aim*4));put('zip'+s,rot(lean*.3,0,yaw*.49))
 for arm in [True,False]:
  a,b,c=[x+s for x in (['shoulder','elbow','wrist'] if arm else ['hip','knee','ankle'])]
  parent=skeleton[a][0];o=W[parent]+Q[parent].apply(P[a]-P[parent])
  u=P[b]-P[a];v=P[c]-P[b];l=norm(u);m=norm(v)
  f=(13 if arm else 19)+3*j
  d=X[:,f:f+3]-o;length=np.clip(norm(d),33 if arm else 43,l+m-.18);d=unit(d)
  near=(l*l-m*m+length**2)/(2*length)
  pole=vec(g*31,-45,-21) if arm else np.cross(vec(-1,0,-g*.05),d)
  pole=unit(pole-d*(d*pole).sum(1,keepdims=True))
  mid=near*d+np.sqrt(np.maximum(l*l-near**2,0))*pole;end=length*d-mid
  # Bind plane is resolved from the actual rest triangle.
  qa=basis(mid,end)*basis(u,v).inv();qb=basis(end,mid)*basis(v,u).inv()
  put(a,qa,world=True);put(b,qb,world=True)
  if arm:
   put('elbowCushion'+s,mix(qa,qb,.5),world=True)
   bend=np.clip((41-length)/12,0,1)
   put('flex'+s,pos=W[b]+pole*bend*.48)
   hand=align(qb.apply(P['palm'+s]-P[c]),unit(end)*.81+vec(0,.02,.19))*qb
   if g<0:hand=mix(hand,align(hand.apply(P['beam_R']-P['lamp_R']),vec(0,0,1))*hand,aim)
   put(c,hand,world=True);put('twist'+s,mix(qb,hand,.53),world=True);put('palm'+s)
   for finger in ('thumb','index','middle','little','ringFinger'):
    line=verts[bounds[parts.index(finger+s)]:][:128].reshape(16,8,3).mean(1)
    ax=unit(np.cross(line[5]-line[0],line[12]-line[5]))
    for idx,angle in enumerate([26,48,36]):
     put(finger+str(idx+1)+s,R.from_rotvec(ax*np.deg2rad(X[:,27+j,None]*(11 if finger=='thumb' else angle))))
  else:
   put('hipCushion'+s,mix(Q[parent],qa,.53),world=True);put('kneeCushion'+s,mix(qa,qb,.5),world=True)
   put(c,rot(X[:,25+j]-np.clip((X[:,20+j*3]-35)*.73,0,48),g*6+footYaw[:,j],0),world=True)
for k in names:
 if k not in Q:put(k)
# Rotate airborne bodies around their centre and align landing envelope.
pivot=W['pelvis'];globalR=rot(flip,turn,0)
world={k:globalR.apply(p-pivot)+pivot for k,p in W.items()}
floor=np.minimum.reduce([world[k][:,1]-radius for k,radius in [('head',21),('chest',18),('pelvis',14),('knee_L',7),('knee_R',7),('heel_L',0),('heel_R',0),('ball_L',0),('ball_R',0),('wrist_L',6),('wrist_R',6),('elbow_L',6),('elbow_R',6)]])
shift=vec(0,rise-np.minimum(floor,0)-drop*np.maximum(floor,0),travel)
for row in rows:
 if row['id'] not in ('AX1','BX1'):continue
 f=row['start']
 for k in range(1,row['total']):
  j='heel_R' if k<=9 else 'heel_L'
  idx=f+k
  shift[idx]+=shift[idx-1]+world[j][idx-1]-world[j][idx]
 shift[f+row['total']:f+row['total']+3]=shift[f+row['total']-1]
trans['root']=world['root']+shift;local['root']=globalR
mat=np.stack([(globalR*Q[k]).as_matrix() for k in names],1)
pos=np.stack([world[k]+shift for k in names],1)
def angles(k):
 a=local[k].as_euler('xyz')
 if k=='root':return vec(flip,turn,0)
 for r in rows:
  i=r['start'];j=i+r['total']+3;a[i:j]=np.unwrap(a[i:j],axis=0)
 return np.rad2deg(a)
data=np.stack([np.column_stack((trans[k],angles(k))) for k in names],1)
assert np.isfinite(data).all()
np.savez(D/'keys.npz',names=names,data=data,pos=pos,mat=mat)
save()
for k in ['elbow_R','wrist_R','lamp_R','beam_R']:
 print(k,pos[next(x['start'] for x in rows if x['id']=='36')+np.array([2,7,9]),names.index(k)].round(2))
