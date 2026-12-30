from motion4 import *
def finale(i,P,m,f):
 N=m['total'];hits=m['at'];first=hits[0];last=hits[-1]
 def ramp(a,b):
  u=max(0,min(1,(f-a)/(b-a)));return u*u*(3-2*u)
 def wave(a,b,c):return ramp(a,b)*(1-ramp(b,c))
 def key(*a):return np.interp(f,*zip(*a))
 arc=ramp(1,first)*(1-ramp(last+3,N-4));entry=wave(1,4,first+3);rel=wave(last,last+7,N)
 q=[wave(x-5,x,x+5) for x in hits];beats=sum(q);swing=sum(u*(-1)**j for j,u in enumerate(q))
 burst=q[-1];climb=0;hop=0;lean=turn=shift=spin=tilt=drift=0;duck=8*entry;gap=0
 sc=[202,190,0,177,196,168][i]/180
 if i==0:
  duck+=10*arc+7*burst;lean=15*entry+9*beats+13*burst+10*rel;turn=-22*entry+32*swing;shift=9*arc+4*beats;gap=8*arc
 if i==1:
  duck+=7*arc+10*burst;lean=8*beats+10*rel;turn=-30*swing;shift=10*arc+7*rel
 if i==3:
  hop=ramp(4,11)*(1-ramp(43,55));duck+=10*wave(1,4,9)+15*wave(51,56,69)
  tilt=key((1,0),(6,0),(11,-21),(23,-29),(35,-48),(41,-71),(45,-53),(54,0))
  spin=360*ramp(11,35);drift=hop*(37+8*beats)
  turn=12*arc;lean=-7*hop;shift=5*arc
 if i==4:
  ascend=[wave(4,13,21),wave(21,27,33),wave(33,42,55)]
  climb=sum(ascend);drift=sum(x*a for x,a in zip(ascend,[6,19,38]));turn=-30*swing;shift=9*climb;duck+=12*wave(15,20,24)+12*wave(27,32,36)+16*wave(46,55,68)
  lean=-8*climb;hop=ascend[1]*.4+ascend[2]*.85
 if i==5:
  duck+=11*wave(26,34,41)+6*entry;turn=55*arc-23*swing;shift=9*arc-9*rel;lean=6*arc+5*rel
 H=P['Hip']+np.array([(-13*arc if i==5 else 0),-(16+duck)*sc,shift])
 Y=R(1,-20+turn*.46);T=R(1,-26+turn)@R(0,7+lean)
 C=H+Y@(P['Spine']-P['Hip'])+T@(P['Chest']-P['Spine'])
 root=R(1,spin)@R(0,tilt)
 out={'Hip':euler(root@Y),'Spine':euler(Y.T@T),'Head':euler(T.T@R(1,turn*.22)@R(0,lean*.3-10*climb-tilt*.45)),'offset':H-P['Hip']+np.array([0,drift,0])}
 for k,s in [(1,'_L'),(-1,'_R')]:
  th,kn,ft=[P[z+s] for z in ['Thigh','Knee','Foot']];p=H+Y@(th-P['Hip'])
  goal=ft+np.array([k*6,0,k*24*sc]);foot=R(1,(8 if k==1 else -32)+turn*.35)
  if i==3:
   a=(f-11)*math.pi/6
   strike=math.cos(a)*k
   aimpoint=p+np.array([k*8,-45-36*(1-strike**2),78*strike])
   goal=goal*(1-hop)+aimpoint*hop;foot=foot@R(0,-30*strike*hop)
  if i==4:goal+=np.array([0,(21+9*k)*hop,k*9*hop])
  if i==5:
   t=wave(2,11,23) if k==1 else wave(17,26,39)
   goal+=np.array([-13*arc,t*9,10*arc*k-7*rel])
  if i in (0,1):goal+=np.array([0,0,gap if k==-1 else 0])
  U,V,err=IK(p,kn-th,ft-kn,goal,np.array([k*.35,0,1]))
  out['Thigh'+s]=euler(Y.T@U);out['Knee'+s]=euler(U.T@V);out['Foot'+s]=euler(V.T@foot)
  sh,el,wr=[P[z+s] for z in ['Shoulder','Elbow','Wrist']]
  p=C+T@(sh-P['Chest']);strike=(beats+k*swing)/2
  target=C+sc*np.array([k*17,14 if k==1 else 16,43 if k==1 else 27])
  pole=np.array([k*.67,-1,-.37])
  if i==0:
   target+=np.array([k*(6*entry-9*strike),-14*entry-19*strike-17*burst-8*rel,23*strike-9*q[0]+15*burst])
   pole=np.array([k*(.67+q[0]),-1+1.6*q[0],-.37+q[0]])
  if i==1:
   target+=np.array([-k*9*strike,-19*strike+8*entry-17*burst,34*strike+28*burst+9*entry])
  if i==3:target=target*(1-hop)+hop*(p+[k*44,k*12,-k*22])
  if i==4:target+=np.array([-k*8*strike,-21*entry+strike*(24+39*ascend[-1]),16*strike-8*climb])
  if i==5:
   target+=np.array([-10*k*arc,13*k*entry-13*arc+34*burst+17*strike,10*arc+15*strike+24*rel])
  U,V,err=IK(p,el-sh,wr-el,target,pole)
  out['Shoulder'+s]=euler(T.T@U);out['Elbow'+s]=euler(U.T@V)
  out['Wrist'+s]=[-29*strike if i==5 else -6*strike,7*entry,k*8*beats]
  for digit in ['Index','Middle','Ring','Pinky']:
   for j in range(1,4):out[digit+str(j)+s]=[0,0,-k*(.14 if i==5 else .6 if i in [3,4] else 1)*(44 if j==1 else 58)]
  if i==3:out['Fold'+s]=[-12*hop,0,k*(10+12*hop)]
  if i==5:out['Curl'+s]=[10*rel,turn*.3,k*7*math.sin((f-2)*math.pi/6)*arc]
 if i==0:out.update(Knot=[lean*.6,0,turn*.27],Rope=[duck*.45,0,turn*.08])
 if i==4:
  out['Jaw']=[11*climb,0,0]
  for j in range(8):out['Tail'+str(j)]=[-2*climb,5*math.sin(f*.24-j*.45)-turn*.07,0]
 return {k:np.round(v,5).tolist() for k,v in out.items()}
if __name__=='__main__':
 B=json.loads((W/'book.json').read_text('utf8'));dest=W/sys.argv[1];dest.mkdir()
 for i,n in roles.items():
  P={k:np.array(v) for k,v in json.loads((W/'Rig04'/(n+'.json')).read_text())['pos'].items()}
  m=next(m for m in B[str(i)] if m['id']=='88')
  frames=[finale(i,P,m,f) for f in range(1,m['total']+1)]
  for k in frames[0]:
   if k=='offset':continue
   v=np.unwrap(np.array([r[k] for r in frames]),period=360,axis=0)
   for r,x in zip(frames,v):r[k]=x.tolist()
  (dest/(n+'.json')).write_text(json.dumps([dict(id='88',frames=frames,marks=[2,*m['at'],m['total']])]))
