from hero2 import *
import re
def performance(i,P,m,f):
 code=m['id'];N=m['total'];at=m['at'];text=m['body'];name=m['name'];kind=m['kind'];num=int(code[-2:]);b=code.startswith('B')
 h=[202,190,0,177,196,168][i];sc=h/180
 x=(f-1)/max(1,N-1);t=2*np.pi*x
 def ramp(a,b):
  u=np.clip((f-a)/max(.01,b-a),0,1);return u*u*(3-2*u)
 def bell(a,b,c):return ramp(a,b)*(1-ramp(b,c))
 def has(s):return any(y in text for y in s)
 side=1;force=kick=lean=turn=duck=extend=sweep=step=air=guard=block=flinch=fall=roll=grab=height=drift=spin=0.
 swing=sin(t);pulse=sin(math.pi*x)**2;phase=0;lift=0;push=0;travel=0
 if 'S' in code and code[0] in 'AB':
  if num<2:lean=(1 if num else .6)*sin(t);guard=lean*.12;duck=(.03 if num==0 else .05)*pulse
  elif num in [2,3]:step=(1 if num==2 else -1)*swing;turn=-8*step;duck=.05*swing*swing
  elif num==4:duck=ramp(1,11);guard=duck*.55
  elif num in [5,6]:duck=.45*pulse;lean=pulse*3
  else:air=1 if num>=10 else .4+.6*pulse;lean={7:0,8:6,9:-5,10:1,11:5}[num]*air;turn=10*swing
 elif code.startswith('S'):
  if num<4:guard=1;duck=.9*(num%2);block=bell(1,4,N) if num>1 else 0;lean=2*pulse-11*block
  elif num<12:flinch=bell(1,4,N);lean=flinch*([-16,-26,-12,-20,22,31,8,13][num-4]);turn=(-1)**num*flinch*(10+num);duck=flinch*(.65 if num>=10 else .18)
  elif num in (12,13,14,16,17):air=.8;flinch=pulse;roll=(-1 if num!=14 else 1)*[32,59,360,0,34,28][num-12]*x;drift=17*pulse
  else:
   fall=(ramp(1,N*.78) if num in (15,18,19) else 1-ramp(N*.22,N) if num>=22 else 1)
   roll=(-1 if num in (15,18,20,22) else 1)*90*fall;drift=6*pulse if num==15 else 0;lean=12*pulse
 elif code.startswith('V'):
  hit=at[0];attacker=int(code[1:3]);phase=ramp(2,hit);fall=ramp(hit-4,hit+3)
  grab=bell(1,hit*.5,hit+4);cross=num==22 or '换' in m['landing'];air=phase*(1-fall)
  roll=(-1 if not cross else 1)*(90*phase+(180 if cross else 0)*sin(math.pi*phase)*.42)
  drift=sin(math.pi*phase)*(28+num*.65+attacker*1.4);travel=(1 if cross else -1)*(85+num*.8)*ramp(2,N-2)
  turn=sin(math.pi*phase)*(36+attacker*2);flinch=bell(hit-3,hit,hit+7);lean=13*grab
 elif code[0] in 'CE':
  hit=at[0] if at else int(N*.45);grab=bell(1,hit*.62,hit+6);duck=.62*grab
  spin=(150 if num in (22,52) else 36)*bell(2,hit,N);lean=grab*21;force=bell(hit-5,hit,N-4);step=.45*pulse;flinch=force if code[0]=='E' else 0
 else:
  j=int(np.argmin([abs(a-f) for a in at]));hit=at[j]
  wind=max(1,hit-8) if not j else (at[j-1]+hit)/2;end=min(N,hit+13) if j+1==len(at) else (hit+at[j+1])/2
  force=bell(wind,hit,end);pre=bell(1,max(2,at[0]-3),at[0]);follow=bell(at[-1],min(N-1,at[-1]+4),N)
  side=(-1 if (has('后') and not has('前')) or num in (2,5,8,11,14,17,24,27,30,33,36,39,46,50,54,57,68,72,74) else 1)*(-1)**j
  kick=(num<=18 and (num-1)%6>=3 or num in (26,27,28,32,33,34,40,49,56,57,58,66) or has('踢膝腿蹬足脚踝踵靴剪') and not has('双掌拳') or (i==3 and num in [45,46,47,62,83,86,87,88]))
  sweep=kind.startswith(('扫','低')) or has('扫踝')
  height= -33 if sweep else 30 if kind.startswith('浮') or has('顶颌升挑') else -14 if has('肋腹腰') else 8 if has('脸头肩') else 0
  if kick and has('膝'):height-=7
  extend=force*(.68 if has('肘膝肩') else 1)
  lift=bell(1,max(2,at[0]-2),N) if kick else 0
  if kick:
   side*=(-1)**j
   if len(at)>1:
    lift=ramp(1,max(4,at[0]))*(1-ramp(at[-1],min(N,at[-1]+10)))
    extend*=.93 if j%2 else 1
    height+=(-6 if j%2 else 4)
   else:lift=max(lift,force)
  duck=(.65 if 7<=num<=12 else .06)+(.55 if sweep else .16)*force+.18*pre
  turn=side*(12*pre-(27+6*b)*force+7*follow);lean=force*(11 if not kick else -14)+pre*4+follow*3
  push=force*(7+3*b)+3*follow;guard=.22*pre
  if num in range(13,19) or '空' in m.get('input',''):air=.68+.22*pulse
  if num in (19,20,59,60) or kind=='移':
   step=swing*(1 if num!=20 else -1);turn=step*14;lean=8*pulse*(1 if num!=20 else -1);duck=.23*pulse;force=extend=lift=0;kick=False
   if num==59:turn-=17*pulse;guard=.54*pulse
   if num==60:turn+=14*pulse;guard=-.46*pulse
   if num==61:air=.75*pulse;lean+=9*pulse
  if num in [21,22,51,52]:grab=force;lean=force*14
  if i==3 and num in (47,62,76,88):spin=360*ramp(1,at[-1]+5)
  if i==5 and num==62:grab=pre;push-=7*pre
  if i==4 and num in (46,47):drift=bell(at[0]-4,at[-1]+2,N)*(10 if num==46 else 20)
  if i==0 and num==62:guard=bell(1,5,11)
  if num==25:lean+=14*force;turn-=12*force
  if num==42:turn+=23*force;guard+=pre
  if num==44:height-=24;turn+=21*force
  if num==61:push+=10*force;turn+=18*pre
  if num==65:turn+=68*force;lean-=9*force
  if num==75:lean+=23*force;height=-22
  if num==76:grab=pre;push+=13*force
  if num==77:height=-36;turn-=33*force
  if num==78:lean+=17*force;push+=11*force;turn-=17*force
  if num==88:lean+=follow*16
 stance=[-17,-24,0,-31,-19,-35][i]+(11 if b else 0)
 drop=[18,16,0,13,21,14][i]+duck*22+3*b
 H=P['Hip']+[-side*lift*14,-drop*sc+lift*6,push*sc]
 Y=R(1,stance+turn*.46);T=R(1,stance+turn)@R(0,7+lean+duck*9)
 C=H+Y@(P['Spine']-P['Hip'])+T@(P['Chest']-P['Spine'])
 if fall:
  Y=R(1,(stance+turn*.46)*(1-fall));T=R(1,(stance+turn)*(1-fall))@R(0,(7+lean+duck*9)*(1-fall))
  C=H+Y@(P['Spine']-P['Hip'])+T@(P['Chest']-P['Spine'])
 root=R(1,spin)@R(0,roll)
 out={'Hip':euler(root@Y),'Spine':euler(Y.T@T),'Head':euler(T.T@R(1,.25*turn)@R(0,lean*.55+flinch*9)),'offset':H-P['Hip']+np.array([0,drift-fall*(H[1]-16),travel])}
 for k,s in [(1,'_L'),(-1,'_R')]:
  th,kn,ft=[P[z+s] for z in ['Thigh','Knee','Foot']];p=H+Y@(th-P['Hip'])
  goal=ft+np.array([k*(6+2*b),max(k*step,0)*7,k*(24+3*b+step*12)*sc]);foot=R(1,8 if k==1 else -32)
  if air:goal+=np.array([3*k,air*(29+k*12),air*k*9]);foot=foot@R(0,32*air)
  if fall:goal=(1-fall)*goal+fall*(p+[k*5,-100,0]);foot=R(0,35*fall)
  if kick and k==side:
   target=p+np.array([k*(8+6*sweep),-22+(22+height)*extend,25+61*extend])*sc
   goal=goal*(1-lift)+target*lift;foot=R(0,-27*extend)
  elif kick:foot=foot@R(1,-side*32*lift)
  U,V,err=IK(p,kn-th,ft-kn,goal,np.array([k*.42,0,1]))
  out['Thigh'+s]=euler(Y.T@U);out['Knee'+s]=euler(U.T@V);out['Foot'+s]=euler(V.T@foot)
  sh,el,wr=[P[z+s] for z in ['Shoulder','Elbow','Wrist']];p=C+T@(sh-P['Chest'])
  target=C+sc*np.array([k*(16+2*b+3*(i in [0,4])),(13 if k==1 else 17)+3*b+guard*8,(43 if k==1 else 26)+5*b-guard*5])
  if k==side or has('双两') and not code.startswith('V'):
   if not kick:target+=sc*extend*np.array([-9*k,height-4,43 if k==1 else 62])
  if kick:target+=np.array([k*11*lift,3*lift,-24*lift if k==side else 1])
  target+=np.array([k*(flinch*22-grab*6),-15*flinch-grab*22+air*8,-20*flinch+grab*18])
  if fall:target=target*(1-fall)+(p+np.array([k*36,-39,0]))*fall
  U,V,err=IK(p,el-sh,wr-el,target,np.array([k*.66,-1,-.34]))
  out['Shoulder'+s]=euler(T.T@U);out['Elbow'+s]=euler(U.T@V)
  out['Wrist'+s]=[-15*extend,8*guard,k*(12*grab+flinch*13)]
  for digit in ['Index','Middle','Ring','Pinky']:
   for j in range(1,4):out[digit+str(j)+s]=[0,0,-k*(.22 if i==5 else .58 if i==4 else 1)*(42 if j==1 else 57)*(1-.5*grab)]
  if i==3:out['Fold'+s]=[-7*lift,0,k*(10+14*force+9*guard)]
  if i==5:out['Curl'+s]=[lean*.65,turn*.34,k*6*swing]
 if i==0:out.update(Knot=[lean*.66,0,turn*.24],Rope=[duck*6,0,turn*.18])
 if i==4:
  out['Jaw']=[10*force+7*flinch,0,0]
  for j in range(8):out['Tail'+str(j)]=[lean*.16,5*sin(t-j*.42)*(1-fall)-turn*.08+(87 if j==0 else 0)*fall,0]
 return {k:np.round(v,4).tolist() for k,v in out.items()}
if __name__=='__main__':
 dest=W/sys.argv[1];dest.mkdir()
 book=json.loads((W/'book.json').read_text('utf8'))
 for i,n in roles.items():
  P={k:np.array(v) for k,v in json.loads((W/'Rig04'/(n+'.json')).read_text())['pos'].items()}
  heroes={m['id']:m for m in json.loads((W/'Keys02'/(n+'.json')).read_text())}
  out=[]
  for m in book[str(i)]:
   k=m['id'];N=m['total']
   frames=heroes[k]['frames'] if k in heroes else [performance(i,P,m,f) for f in range(1,N+1)]
   keys=set().union(*frames);values={}
   for j in sorted(keys):
    v=np.array([row.get(j,[0,0,0]) for row in frames])
    if j!='offset':v=np.unwrap(v,period=360,axis=0)
    assert np.isfinite(v).all()
    values[j]=np.round(v,4).tolist()
   out.append(values)
  (dest/(n+'.json')).write_text(json.dumps(out,separators=(',',':')))
  print(n,len(out),flush=True)



