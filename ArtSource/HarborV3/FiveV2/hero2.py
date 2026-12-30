from parts import *
import sys,math
from math import radians,cos,sin
def unit(v):return v/max(np.linalg.norm(v),1e-9)
def R(a,d):
 t=radians(d);s,c=sin(t),cos(t)
 m=np.eye(3);i,j=(a+1)%3,(a+2)%3;m[i,i]=m[j,j]=c;m[i,j]=-s;m[j,i]=s;return m
def aim(a,b):
 a,b=unit(a),unit(b);x,y,z=np.cross(a,b);m=np.array([[0,-z,y],[z,0,-x],[-y,x,0]])
 return np.eye(3)+m+m@m/max(1.e-6,1+a@b)
def euler(m):
 return np.rad2deg([math.atan2(m[2,1],m[2,2]),math.asin(np.clip(-m[2,0],-1,1)),math.atan2(m[1,0],m[0,0])])
def IK(a,b,c,target,pole):
 v=target-a;L=np.linalg.norm(b);l=np.linalg.norm(c);d=np.clip(np.linalg.norm(v),abs(L-l)+.01,L+l-.015)
 u=unit(v);x=(L*L+d*d-l*l)/(2*d);e=x*u+unit(pole-u*(pole@u))*np.sqrt(max(0,L*L-x*x))
 r=aim(b,e);s=aim(r@c,d*u-e)@r
 return r,s,np.linalg.norm(v)-d
moves={0:[('41',36,[1,6,18,30,36])],1:[('35',33,[1,9,13,18]),('67',21,[1,7,10]),('68',27,[1,9,13])],3:[('38',32,[3,5,7,9,13,21])],4:[('45',26,[2,5,8,20])],5:[('41',25,[2,5,7,9])]}
def pose(i,P,code,N,f):
 def key(*pairs):return np.interp(f,*zip(*pairs))
 q=0.;tw=0.;shift=0.;drop=0.;rise=0.;lift=0.;ext=0.;brace=0.
 if i==0:
  q=key((1,0),(6,.65),(18,.85),(30,1),(36,1));drop=13*q;tw=15*q;shift=-7*q;brace=key((18,0),(30,1),(36,1))
 elif i==1:
  t={'35':13,'67':7,'68':9}[code];q=key((1,0),(t-4,-.24),(t,1),(t+2,.9),(N,0))
  shift=q*({'35':6,'67':9,'68':12}[code]);tw=q*(32 if code=='67' else -28);drop=3*q
 elif i==3:
  lift=key((1,0),(3,.81),(5,1),(13,1),(21,.76),(28,0));ext=key((1,0),(3,.18),(5,1),(7,.38),(9,.98),(11,.34),(13,1),(18,.16),(21,.13),(28,0));tw=lift*27;drop=-6*lift
 elif i==4:
  rise=key((1,0),(2,-.33),(5,.8),(8,1),(14,.49),(20,-.22),(26,0));drop=-10*rise;tw=-28*rise;shift=6*rise
 elif i==5:
  q=key((1,0),(2,.28),(5,.85),(7,1),(9,.87),(16,.35),(25,0));tw=33*q;shift=-12*q;drop=5*q;brace=key((5,0),(9,1),(15,0))
 h=[202,190,0,177,196,168][i];sc=h/180
 H=P['Hip']+[-13*lift,-(16+drop)*sc,shift];a=-23+tw*.45;Y=R(1,a);T=R(1,-27+tw)@R(0,8+q*5-16*lift-rise*7)
 C=H+Y@(P['Spine']-P['Hip'])+T@(P['Chest']-P['Spine'])
 out={'Hip':euler(Y),'Spine':euler(Y.T@T),'Head':euler(T.T@R(1,tw*.12)@R(0,(-11*brace if i==0 else -6*rise))),'offset':H-P['Hip']}
 for k,s in [(1,'_L'),(-1,'_R')]:
  th,kn,ft=[P[z+s] for z in ['Thigh','Knee','Foot']];p=H+Y@(th-P['Hip'])
  goal=ft+[k*6,0,k*26*sc];foot=R(1,8 if k==1 else -32-27*lift)
  if i==3 and k==1:
   goal=goal*(1-lift)+lift*(p+np.array([4,-31+(34+key((5,3),(9,-4),(13,8)))*ext,30+50*ext]));foot=R(0,-31*ext)
  if i==5 and k==1:
   goal[2]-=key((1,0),(3,11),(12,11),(21,0));goal[1]+=key((1,0),(2,4),(3,0),(12,0),(16,3),(21,0))
  if i==0 and k==-1:foot=R(1,-32-23*key((6,0),(18,1)))
  U,V,err=IK(p,kn-th,ft-kn,goal,np.array([k*.34,-.02,1]))
  out['Thigh'+s]=euler(Y.T@U);out['Knee'+s]=euler(U.T@V);out['Foot'+s]=euler(V.T@foot)
  sh,el,wr=[P[z+s] for z in ['Shoulder','Elbow','Wrist']]
  p=C+T@(sh-P['Chest']);a0,b0=el-sh,wr-el
  target=C+sc*np.array([k*17,14 if k==1 else 16,43 if k==1 else 27])
  if i==0:target+=q*np.array([3*k,-25+18*brace*(k==1),-8+18*brace*(k==1)])
  if i==1 and k==(1 if code!='67' else -1):target+=q*np.array([-k*10,-21 if code=='67' else (-1 if code=='68' else -5),47])
  if i==3:target+=lift*np.array([k*8,3*k,-21 if k==-1 else -6])
  if i==4 and k==1:target+=rise*np.array([-6,58,-4])
  if i==5:
   target+=q*(np.array([-22,12-19*brace,-8-12*brace]) if k==1 else np.array([11+8*brace,-15+31*brace,3+20*brace]))
  U,V,err=IK(p,a0,b0,target,np.array([k*.57,-1,-.4]))
  out['Shoulder'+s]=euler(T.T@U);out['Elbow'+s]=euler(U.T@V)
  if i==5:out['Wrist'+s]=[-32*q if k<0 else 22*q,0,k*26*q]
  if i!=5:
   for digit in ['Index','Middle','Ring','Pinky']:
    for j in range(1,4):out[digit+str(j)+s]=[0,0,-k*(44 if j==1 else 60)]
  if i==3:out['Fold'+s]=[-8*lift,0,k*(8+14*lift)]
  if i==5:out['Curl'+s]=[q*8,tw*.15,k*5*brace]
 if i==0:out.update(Knot=[q*15-8*brace,0,0],Rope=[q*4,0,tw*.23])
 if i==4:
  out['Jaw']=[max(0,rise)*12,0,0]
  for j in range(8):out['Tail'+str(j)]=[rise*5,6*sin(f*.27-j*.42),0]
 return {k:np.round(v,5).tolist() for k,v in out.items()}
if __name__=='__main__':
 dest=W/sys.argv[1];dest.mkdir()
 for i,n in roles.items():
  P={k:np.array(v) for k,v in json.loads((W/'Rig04'/(n+'.json')).read_text())['pos'].items()}
  seq=[]
  for code,N,marks in moves[i]:
   frames=[pose(i,P,code,N,f) for f in range(1,N+1)]
   for k in frames[0]:
    if k=='offset':continue
    v=np.unwrap(np.array([r[k] for r in frames]),period=360,axis=0)
    for r,x in zip(frames,v):r[k]=x.tolist()
   seq.append(dict(id=code,marks=marks,frames=frames))
  (dest/(n+'.json')).write_text(json.dumps(seq))

