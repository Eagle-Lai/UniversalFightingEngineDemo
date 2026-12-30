"""A-Shan 15. Kinematic goals and timing only. No motion curves are read."""
import numpy as np,json
from pathlib import Path
from math import sin,cos,pi
D=Path(__file__).resolve().parent
rows=json.load(open(D/'clips.json',encoding='utf8'))['rows']
def ease(t):
 t=max(0,min(1,t));return t*t*(3-2*t)
def bell(t,a,b,c):return ease((t-a)/max(.02,b-a)) if t<=b else ease((c-t)/max(.02,c-b))
def lerp(a,b,t):return a+(b-a)*t
def tokens(seq):return seq.split()
# First letter is the striking side. Left leads in A, right leads in B.
actions={}
for label,seq in [
 ('A','Ljab Rcross Rhammer Ltoe Lshin Rside Lbody Rscoop Lupper Ltoe Rhook Lsweep Ltap Rslap Rhammer Lknee Lscissor Rheel'),
 ('B','Rtap Lbody Lcross Rtoe Rknee Lside Rbody Lelbow Bupper Rtoe Lhook Rsweep Rknife Relbow Bsmash Rknee Lside Rheel')]:
 actions.update({label+str(i+1).zfill(2):v for i,v in enumerate(tokens(seq))})
for n,seq in [(21,'Bcatch Bdraw Ljab Lelbow Rhammer Lshin Rknee Rheel Ltap Rcross Lhigh Rtoe Lknee Rside Rlowgun Rgun Bgun Rcross Lslap Lsweep none Relbow Rslap Lshin Rupper Bhigh Lupper Rknife Lshoulder Rside Bbelt Bdraw Ltap Rcross Bsmash Lknee Rside Rheel'),(61,'Rlowgun Rcross Ltoe Bpush Relbow Rknee Rbody Lshin none Lelbow Rshin Lhammer Rupper Lknee Bsmash Bpush Rtoe Rshoulder Lshoulder/Rcross Lsweep/Rshin Rscoop/Lelbow Rslap Ljab/Rcross/Ljab Ltoe/Rshin/Lsweep Ltap/Rknife/Ljab/Rcross Lside/Rside/Lheel Rgun/Ljab/Rbody/Lslap/Rpush Relbow/Lhigh/Rcross/Lside/Relbow/Lknee/Rslap')]:
 actions.update({str(i+n):u for i,u in enumerate(tokens(seq))})
actions.update({'B38':'Lcross','E21':'Bpush','E22':'Lelbow','E51':'Relbow','E52':'Rside','C21':'Bcatch','C22':'Bdraw','C51':'Bbelt','C52':'Bturn'})
def goal(r,t):
 i=r['id'];n=r['total'];q=(t-1)/(n-1);ph=q*2*pi;k=int(i[-2:] if i[-2:].isdigit() else i[-1]);h=r['at'];travel=r['travelCm'];side=dz=turn=roll=rise=flip=drop=shock=aim=0.
 b=float(i.startswith('B') or i=='60')
 if i in ['59','60']:b=abs(b-ease((q-.08)/.8))
 sign=1-2*b
 # Scapula plane and relaxed guard. Ankle heights include the sole.
 low=2.9+2.65*b;lean=3+5*b;yaw=-17*sign
 hand=np.array([[25,132,47],[-27,137,33]],float)*(1-b)+np.array([[29,129,31],[-23,127,49]],float)*b
 foot=np.array([[16,9,12*sign],[-16,9,-12*sign]],float)
 grip=np.array([.46,.77])*(1-b)+np.array([.81,.37])*b
 pitch=np.zeros(2);tw=np.array([-.08,.12]);reach=np.zeros(2)
 depth=0;advance=0
 def palm(j,u,w):hand[j]=lerp(hand[j],np.array(u),w)
 def step(j,u,w):foot[j]=lerp(foot[j],np.array(u),w)
 if i[1:2] in ['S','X'] and i[0] in 'AB':
  a=k if i[1]=='S' else k+12
  if a<2:
   freq=1+a;breath=sin(ph*freq)
   low+=(.48+.28*a)*breath;side=(.82+1.03*b)*sin(ph);yaw+=(2.3+1.6*b)*sin(ph)
   hand[:,1]-=breath*np.array([.95,1.32]);hand[:,2]+=np.array([1.8,-.6])*sin(ph*freq)
   grip+=np.array([.04,.018])*breath
  if a in [2,3,12]:
   advance=q*travel;run=a==12
   low+=2.25+run*4-(1.45+run)*cos(2*ph);lean+=run*11;yaw+=sin(ph)*(8+run*6)
   for j in [0,1]:
    f=(q+.5*j)%1;foot[j,2]+=travel*((ease(f*2) if f<.5 else 1)-f-.25)
    foot[j,1]+=(6.5+run*10)*sin(pi*min(1,2*f))**2
    hand[j,2]-=(6+run*13)*sin(2*pi*f);hand[j,1]-=run*12
    if run:pitch[j]=-17*sin(pi*min(1,2*f))**2
   side+=3*sin(ph)
  elif a==4:low+=24*ease(q*1.6);lean+=12*ease(q*1.6);hand[:,2]+=3*ease(q)
  elif a in [5,6]:
   t0=q if a==5 else 1-q;v=bell(t0,0,.47,1)
   low+=12*v-2*t0;lean+=11*v;hand[:,1]+=-10*v+10*t0;hand[:,2]+=7*v
  elif a in [7,8,9,10,11]:
   p=sin(pi*q)**2 if a<=9 else 1-ease(q)
   rise=47*p;advance=travel*q;foot[:,1]+=p*np.array([14,9]);foot[:,2]+=p*np.array([13,-7])
   hand[:,1]+=np.array([12,-9])*p;hand[:,2]+=np.array([4,-6])*p;lean+=p*(8 if a==8 else -3);pitch+=p*15
  elif a==13:
   turn=180*ease(q);yaw+=13*sin(ph)
   for j in [0,1]:foot[j,1]+=9*bell(q,j*.5,.25+j*.5,.5+j*.5)
   hand[:,1]+=6*sin(pi*q)
  elif a==14:
   v=sin(pi*q)**2;side=18*v;roll=-16*v;low+=10*v;lean+=5*v;hand[:,0]+=19*v
 elif i in ['59','60']:
  a=1 if i=='59'else -1
  for j in (0,1):
   f=ease((q-j*.39)/.61);foot[j,2]=(1-2*j)*12*a*(1-2*f);foot[j,1]+=9*sin(pi*f)
  low+=3*sin(pi*q)**2;side=4*a*sin(ph);hand[:,1]+=5*sin(pi*q)
 elif i[0] in ['S','V']:
  u=bell(t,1,min(4,n/3),n);shock=u
  if i[0]=='V':
   latch=4 if i.endswith('21') else 6;fall=ease((t-latch)/max(h[0]-latch,2));arc=sin(pi*fall);unit=int(i[1:3])
   advance=travel*fall;rise=arc*((17 if k==21 else 38)+unit*.65);flip=(-91 if k in [21,51] else 92)*fall
   drop=fall;turn=(-132 if '换' in r['landing'] else 16)*fall;roll=(unit-5)*arc
   foot[:,1]+=[9*arc,13*arc];hand[:,0]*=1+.74*arc;hand[:,1]+=arc*12;grip[:]=.18
  elif k<4:
   shock=0;low+=19*(k%2);lean+=8*(k%2);yaw=-6
   hand=np.array([[17.,142,36],[-17.,144,34]])
   if k<2:hand[:,1]+=.85*sin(ph)
   else:lean-=10*u;dz-=4*u;hand[:,2]-=6*u;grip+=.1*u
  elif k<12:
   heavy=k%2;w=(.58+heavy*.42)*u
   lean+=w*[-19,-26,-16,-22,22,28,9,14][k-4];yaw+=w*(20 if heavy else -17);dz-=5*w
   hand[:,0]*=1+.58*w;hand[:,2]-=8*w;hand[:,1]+=(14 if k<6 else -13)*w
   if k in [10,11]:low+=14*w;foot[0,1]+=10*w;foot[0,2]-=9*w
   grip[:]=.28
  else:
   if k<18:
    a=sin(pi*q);v=ease(q);rise=[42,38,61,33,14,27][k-12]*a
    flip=[-37,-52,-360,-65,22,-26][k-12]*v;roll=12*a
    advance=travel*(v if k!=16 else a)
    if k==16:dz=-22*a
   else:
    v=ease(q*1.6) if k<20 else 1. if k<22 else 1-ease(q)
    a=sin(pi*v);flip=(-91 if k%2==0 else 91)*v;drop=v;rise=13*a
   foot[:,1]+=a*np.array([12,5]);hand[:,0]*=1+.52*a;hand[:,1]+=11*a;grip[:]=.23
 elif i in ['19','20','41','69']:
  a=sin(pi*q)**2;advance=travel*ease(q*1.18);lean+=(11 if i=='19' else -8)*a;low+=8*a
  if i=='41':side=17*a;roll=-17*a;hand[:,0]+=17*a
  else:hand[:,1]-=9*a;hand[:,2]+=6*a
 else:
  assert i in actions,i
  seq=actions[i].split('/');events=(h or [6])+([68] if i=='88' else [])
  air='跳' in r['input'] or '空' in r['input'] or i in ['47','74','75']
  crouch='蹲' in r['input'] or i in ['40','44','61','63','68','71','77','80','84']
  if crouch:low+=18;lean+=10;hand[:,2]+=4
  if air:
   p=(events[0]-1)/(n-1);a=1-((q-p)/max(.03,p if q<p else 1-p))**2
   rise=44*a;foot[:,1]+=[9*a,6*a];hand[:,1]+=3*a
  if travel:
   advance=travel*ease((t-1)/(max(3,events[-1]-1)))
   if i=='88':advance=75*ease((t-1)/37)-22*ease((t-67)/8)
  if i=='61':low+=18*bell(t,1,11,n);foot[1,2]-=27*bell(t,1,11,n);foot[1,1]+=8*(bell(t,1,5,11)+bell(t,11,18,n))
  if i in ['38','B38','62','63']:low+=10*bell(t,1,events[0],n);lean+=9*bell(t,1,events[0],n)
  if i=='88':yaw+=24*bell(t,30,40,51);lean+=9*bell(t,1,3,8)
  for ii,(token,hit) in enumerate(zip(seq,events)):
   j=int(token[0]=='R');g=1-2*j;code=token[1:];prev=events[ii-1] if ii else 1;following=events[ii+1] if ii+1<len(events) else n
   a=max(prev,hit-8);z=min(following,hit+max(4,min(15,.7*(n-hit))))
   strike=bell(t,a,hit,z);load=bell(t,prev,max(prev+.43*(hit-prev),hit-4),hit)*min(1,(hit-prev)/7)
   if i[0]=='C':strike=1-ease((t-hit)/12);load=0
   if strike+load<1.e-7:continue
   w=strike
   kicks=code in ['toe','shin','side','knee','sweep','heel','scissor','hook']
   yaw+=g*(14*load-(28 if code in ['elbow','high'] else 21)*w)
   low+=4*load-(.7 if kicks else 1)*w;lean+=(6 if not kicks else -10)*w-3*load
   side-=g*(7 if kicks else 2.2)*w;dz+=5*w-3*load
   palm(j,[g*31,140,28],load)
   if kicks:
    y,front={'toe':(15,56),'shin':(25,64),'side':(84,76),'knee':(58,33),'sweep':(12,68),'heel':(86,69),'scissor':(73,68),'hook':(19,53)}[code]
    step(j,[g*30,55 if code=='heel' else 36,24],load)
    step(j,[g*(24 if code=='sweep' else 16),y,front],w)
    if code=='scissor':step(1-j,[-g*17,40,42],w)
    if code=='sweep':foot[j,0]+=g*10*sin(pi*(t-hit)/9)*w
    pitch[j]=-24*w if code=='knee' else -12*w
    palm(j,[g*42,122,18],w);palm(1-j,[-g*37,143,34],w)
    if i=='40':
     low+=22*w;lean+=100.6*w;roll+=g*25*w;side-=g*10*w;palm(1-j,[-g*61,37,12],w);grip[1-j]=.6-.56*w
   elif code in ['gun','lowgun']:
    aim=w;palm(1,[-16,130 if code=='gun' else 114,71],w);grip[1]=.7-.58*w
    if i=='37':palm(0,[7,126,52],w)
    if i=='36':
     palm(1,[-24,145,32],bell(t,1,3,7));v=bell(t,8,10,17);palm(1,[-26,142,39],v);aim*=1-v;lean-=7*v
   elif code in ['draw','catch','belt','turn','push','smash'] or token[0]=='B':
    y,z0={'catch':(133,50),'draw':(121,46),'belt':(101,56),'turn':(115,49),'push':(130,60),'smash':(142,54),'upper':(144,55),'high':(147,41)}[code]
    for h0 in (0,1):
     palm(h0,[(1-2*h0)*(12 if code in ['push','upper'] else 18),y,z0-3*h0],w);grip[h0]=lerp(grip[h0],.34,w)
    if i.startswith('C'):
     yaw+=(-8 if k in [22,52] else 12)*sin(pi*q);low+=7*sin(pi*q)
     if k in [22,52]:yaw=max(yaw,-27);hand[1,0]-=13*w;hand[1,1]+=9*w
   else:
    y,z0={'jab':(134,66),'body':(119,62),'cross':(134,75),'upper':(154,56),'scoop':(136,55),'high':(151,39),'elbow':(141,34),'knife':(135,67),'hammer':(143,63),'tap':(132,57),'slap':(146,67),'shoulder':(125,26)}[code]
    if code in ['hammer','slap']:palm(j,[g*22,158,34],load)
    if code in ['upper','scoop']:palm(j,[g*32,112,30],load)
    palm(j,[g*(10 if code in ['high','elbow'] else 16),y,z0],w)
    reach[j]=w*(1 if code in ['elbow','high']else 0)
    tw[j]+=w*(-.7 if code in ['slap','tap']else .62)
    palm(1-j,[-g*29,137,29],w);grip[j]=lerp(grip[j],.1 if code in ['tap','slap','knife'] else .96,w)
 if i in ['21','22','51','52','C51','C21']:
  yaw=max(yaw,-26);hand[1,0]-=9*sin(pi*q);hand[:,2]+=6*sin(pi*q)
 if drop:
  hand=lerp(hand,np.array([[39.,84,6],[-39,84,6]]),drop);foot=lerp(foot,np.array([[15.,9,0],[-15,9,0]]),drop)
  low=lerp(low,.65,drop);lean*=1-drop;yaw*=1-drop;dz*=1-drop
 if travel and not (i[0]=='V' or i.startswith(('AS','BS','AX','BX')) or '空' in r['input']):
  span=75 if i=='88'else travel
  phase=min(1,advance/span) if i!='88' or t<=38 else 1.
  for j in range(2):
   u=max(0,min(1,(phase-(.42 if (j==1)==(span>0) else 0))/.58))
   foot[j,2]+=np.clip(span*(ease(u)-phase),-27,27)
   foot[j,1]=max(foot[j,1],9+8*sin(pi*u)**2)
   if i=='88' and t>66:
    u=max(0,min(1,(t-66-j*3)/5));foot[j,2]+=75-advance-22*ease(u);foot[j,1]+=7*sin(pi*u)
 hand[:,1]-=max(0,low-5)*.85
 return [side,low,dz,lean,yaw,roll,advance,rise,turn,flip,drop,shock,aim,*hand.flatten(),*foot.flatten(),*pitch,*grip,*tw,*reach]
def build():
 x=[goal(rows[0],1)]
 for r in rows:
  assert len(x)==r['start']
  seq=[goal(r,t)for t in range(1,r['total']+1)]
  x.extend(seq+[seq[-1]]*3)
 return np.array(x)
if __name__=='__main__':print(build().shape)

