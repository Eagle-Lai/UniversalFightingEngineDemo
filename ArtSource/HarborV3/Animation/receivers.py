# Throw receiver blocking: damage frame, matched pose, apex, rotation, heel clearance and landing.
# Local yaw is in the victim's facing frame. Depth is measured from the attacker.
import csv
casts={6:9,9:6,7:10,10:7,8:11,11:8}
actions=list(csv.reader((D/'受投.csv').open(encoding='utf-8-sig')))[1:]
def reaction(k,frames):
 r=next(a for a in actions if int(a[0][:2])==casts[partner] and a[1]=='C'+k)
 n=int(r[3]);hit=int(r[4])
 begin('V'+r[0][:2]+r[1],'受投 · '+r[2],n,[hit]);active['landing']=r[5]
 def waypoint(t,Y,Z,angle,yaw,gest):
  l,r,lf,rf=gest
  h=15
  def palm(ch,g):
   w=np.array(hand[ch])*P['pelvis'][1]/103
   if N in (7,9,11):w[0]=max(w[0],36)
   w[0]*=g
   return w
  def boot(ch,g):
   x,y,z,a=foot[ch];return (x*g,y*scale,z*scale,a)
  bend={6:5,7:9,8:7,9:8,10:6,11:11}[N] if abs(angle)>=80 else 14
  if t>1 and t<hit:
   if N==6 and l in 'ag':l='C'
   if N==7:l='o' if angle>85 else 'f'
   if N==8 and abs(angle)>35:rf='q'
   if N==9 and r=='c':r='E'
   if N==10 and angle>90:l='A'
   if N==11 and l in 'acg':l='n'
  def brace(ch,g):
   a=palm(ch,g)
   if 1<t<hit:
    a=.72*a+.28*palm('n',g)
    a[2]=max(a[2],26)
   return a
  key=active['id']
  if N==7 and key in ('V07C22','V11C22') and 4<=t<hit:
   # Keep the knee out of the hip IK singularity through the shoulder roll.
   if key=='V07C22':lf='g'
   else:rf='m'
  if N==10 and key=='V11C22' and t>=hit-5 and t<=hit:lf='g'
  L=brace(l,1);Rt=brace(r,-1)
  if hit-7<=t<=hit+2:
   if N==10 and key in ('V09C22','V09C51','V06C52','V11C21'):Rt=.34*Rt+.66*palm('A',-1)
   if N==10 and key=='V08C21' or N==11 and key in ('V06C51','V11C51'):L=.32*L+.68*palm('A',1)
  pose(t,h,0,bend,0,L,Rt,lf=boot(lf,1),rf=boot(rf,-1),force=.62,glance=8)
  if N==8 and key=='V06C51':
   # Fan the boots around the jaw during release. Clear the near tusk
   # before the rise and bring both feet back in for the rebound.
   def shift(control,amount):
    keys['CTL_'+control+'.tx'][active['start']+t-1]+=amount
   if t in (5,10):
    shift('IK_Arm_L',17.)
    shift('PV_Arm_L',14.)
   if t in (14,19,23,26):
    split={14:5.,19:22.,23:26.,26:16.}[t]
    shift('IK_Leg_L',split)
    shift('PV_Leg_L',split*1.19)
    shift('IK_Leg_R',-split*.51)
    shift('PV_Leg_R',-split*.69)
  if N==9 and key=='V06C21' and t in (5,10,14):
   # Keep the shin behind the thrower's right guard up to the kick-over.
   footR={5:(-4,8,-34,6),10:(-34,52,-16,18),14:(-34,91,42,6)}[t]
   # Sweep outside the compass and let the right arm lead the knee.
   if t==14:
    pos(t,'IK_Arm_R',np.array([-19,142,72])-P['wrist_R'])
    pos(t,'PV_Arm_R',[-18,5,16])
   pos(t,'IK_Leg_R',footR[:3])
   vec(t,'IK_Leg_R',[footR[3],-13,0])
   pos(t,'PV_Leg_R',[-52,footR[1]*.88,-14])
  if N in (7,8,10,11):tools_at(t,0,.55,3,0,bend)
  if N==9:disc(t,0,0,0,rel=0)
  p=om.MVector(0,P['pelvis'][1]-h,0).rotateBy(om.MEulerRotation(math.radians(angle),math.radians(yaw),0))
  pos(t,'root',[-p.x,Y-p.y,86-Z-p.z]);vec(t,'root',[angle,yaw,0])
 # Parameterize the arc by the centre of mass, then solve the offset rotating root.
 # Preserve impact, release and bounce beats. Ease angular velocity before ground.
 scale=P['pelvis'][1]/103
 for t,Y,Z,angle,yaw,gest in frames:waypoint(t,Y,Z,angle,yaw,gest)
 t0=np.array([a[0] for a in frames])
 curve=np.array([a[1:5] for a in frames],float)
 curve[:,0]+=np.clip(1-(t0-1)/7,0,1)*(P['pelvis'][1]-15-curve[0,0])
 curve[:,0]+=np.sin(np.clip((t0-1)/(hit-1),0,1)*math.pi)*{6:13,7:0,8:4,9:6,10:8,11:-2}[N]
 if k in ['22','52'] and curve[-1,1]<0:
  # Start travelling on takeoff, carry across shoulder before final drop.
  for j,t in enumerate(t0):
   if t>=hit:break
   u=(t-1)/(hit-1);w=u*u*(3-2*u)
   curve[j,1]=.38*curve[j,1]+.62*(86+(curve[list(t0).index(hit),1]-86)*w)
   curve[j,2]=.33*curve[j,2]+.67*curve[list(t0).index(hit),2]*w
 for t in range(1,int(t0[-1])+1):
  j=min(len(t0)-2,max(0,np.searchsorted(t0,t)-1))
  a=max(0,j-1);d=min(j+2,len(t0)-1)
  dt=t0[j+1]-t0[j];u=(t-t0[j])/dt
  v=(curve[j+1]-curve[a])*dt/(t0[j+1]-t0[a])
  w=(curve[d]-curve[j])*dt/(t0[d]-t0[j])
  if t0[j]==hit:v[:]=0
  if t0[j+1]==hit:w[:]=0
  Y,Z,angle,yaw=curve[j]+(curve[j+1]-curve[j])*u*u*(3-2*u)+u*(1-u)*((1-u)*v-u*w)
  if t<=hit:
   hidx=list(t0).index(hit);frac=(t-1)/(hit-1)
   if k in ['22','52'] and curve[-1,1]<0:
    # Arc with earlier apex and stable release, carry angular momentum through inversion.
    h0=curve[0,0];h1={6:53,7:29,8:23,9:37,10:25,11:25}[N]
    crest=curve[:hidx,0].max()
    fly=h0+(h1-h0)*frac+(crest-(h0+h1)*.5)*4*frac*(1-frac)
    Y=.9*fly+.1*Y
    if curve[hidx,2]>180:
     q=frac-(.067 if N==6 and active["id"] in ("V10C22","V11C22") else .10)*math.sin(2*math.pi*frac)
     angle=.1*angle+.9*curve[hidx,2]*q
    Z=.25*Z+.75*(86+(curve[hidx,1]-86)*(frac-.105*math.sin(2*math.pi*frac)))
    if N==10 and active['id'] in ('V09C22','V06C52','V11C22'):
     Y-=15*math.exp(-((hit-t-1.4)/2.1)**2)
   elif t>hit-8:
    # Carry weight into the landing earlier instead of overloading last two frames.
    u=(t-hit+8)/8
    Y=.38*Y+.62*((1-u*u)*np.interp(hit-8,t0,curve[:,0])+u*u*curve[hidx,0])
  if N==8 and active['id']=='V06C51':
   # Unfold out of the cradle before the thrower's jaw comes forward.
   # Ease the release into the landing while retaining the backfall beat.
   u=max(0.,min(1.,(t-9.)/12.,(42.-t)/16.))
   Z+=68.*u*u*(3.-2.*u)
  turn=om.MEulerRotation(math.radians(angle),math.radians(yaw),0)
  pivot=om.MVector(0,P['pelvis'][1]-15,0).rotateBy(turn)
  pos(t,'root',[-pivot.x,Y-pivot.y,86-Z-pivot.z]);vec(t,'root',[angle,yaw,0])
 assert any(f[0]==hit for f in frames)
 waypoint(n+1,*frames[-1][1:])
if partner==9:
 if N!=9:reaction('51',[(1,77,86,0,0,'aaba'),(5,74,79,7,8,'gckm'),(10,134,70,-18,18,'fegr'),(14,174,68,-62,16,'PFkk'),(19,166,71,-71,-12,'Oemn'),(23,103,86,-82,-12,'cegk'),(26,28,102,-90,0,'Ocbg'),(30,55,114,-81,0,'Oegk'),(39,26,120,-90,0,'ccba')])
 reaction('21',[(1,77,86,0,0,'ggba'),(5,79,80,-12,5,'Acbg'),(10,97,98,-40,14,'efkc'),(14,68,123,-62,8,'Ookm'),(17,28,140,-90,0,'ocgm'),(21,46,145,-82,0,'Ccgk'),(30,27,146,-90,0,'dcbb')])
 reaction('22',[(1,78,86,0,0,'bgaa'),(6,104,63,19,-18,'mgkg'),(11,172,29,69,-22,'gcqn'),(15,193,-13,125,-12,'cekk'),(19,95,-87,214,5,'Ockm'),(21,28,-134,270,0,'Cogm'),(26,56,-141,281,2,'egbg'),(34,24,-146,270,0,'dcbb')])
 reaction('52',[(1,77,86,0,0,'ngba'),(7,95,66,28,12,'gtgm'),(13,181,50,80,23,'cckn'),(18,207,-5,139,11,'rckk'),(23,188,-83,204,-14,'aFnm'),(27,95,-157,249,-12,'Oekg'),(29,28,-190,270,0,'Cdbm'),(33,58,-202,276,0,'ecgk'),(44,25,-206,270,0,'ccbb')])
if partner==6:
 reaction('21',[(1,88,86,0,0,'agba'),(5,94,75,-16,26,'ofbk'),(10,123,91,-37,55,'Pogn'),(15,81,125,-73,36,'oCkg'),(18,22,141,-90,0,'cokm'),(24,52,146,-83,0,'gbmb'),(31,22,146,-90,0,'cdba')])
 reaction('22',[(1,88,86,0,0,'bgaa'),(6,115,68,17,-38,'egar'),(10,170,37,80,-45,'ggqn'),(14,201,-16,154,-28,'gcnn'),(18,116,-87,229,-5,'Efgk'),(20,22,-131,270,0,'Ockg'),(24,58,-143,280,2,'Aoag'),(32,22,-146,270,0,'ccbb')])
 reaction('51',[(1,88,86,0,0,'mgaa'),(6,90,76,-12,17,'Aebo'),(12,135,90,-38,36,'Fokn'),(16,154,125,-50,12,'OOmo'),(20,87,176,-77,9,'eCbg'),(22,18,194,-90,0,'Ackg'),(28,52,204,-80,-3,'gckk'),(35,21,206,-90,0,'cdba')])
 reaction('52',[(1,88,86,0,0,'aeba'),(8,84,77,8,-12,'ccag'),(14,127,68,-27,-27,'bgkn'),(19,138,86,-62,-12,'fbkm'),(24,70,104,-78,0,'oeck'),(26,21,111,-90,0,'ocbm'),(30,51,115,-82,0,'gekg'),(39,22,116,-90,0,'ccbb')])
if partner==10:
 reaction('21',[(1,81,86,0,0,'aaba'),(5,83,75,10,25,'mbkc'),(10,91,101,-35,14,'Gfng'),(14,64,130,-69,-8,'eOgm'),(16,19,141,-90,0,'oCbb'),(21,41,146,-78,0,'nekg'),(28,19,146,-90,0,'ccba')])
 reaction('22',[(1,81,86,0,0,'hmba'),(5,112,59,21,21,'ghgb'),(11,177,13,100,20,'gcqn'),(14,169,-56,181,0,'ebnk'),(19,19,-136,270,-5,'eOkg'),(23,42,-143,284,0,'ggmg'),(34,19,-146,270,0,'dcba')])
 reaction('51',[(1,81,86,0,0,'mbba'),(6,86,75,17,-8,'gckk'),(12,106,78,6,-29,'cknn'),(17,110,89,-42,-14,'egom'),(22,19,111,-90,0,'oabk'),(27,42,116,-76,0,'gbgm'),(34,19,116,-90,0,'ccbb')])
 reaction('52',[(1,81,86,0,0,'cfba'),(6,110,61,22,-51,'bgkf'),(12,162,30,69,-68,'ecqn'),(17,164,-52,152,-39,'ocnk'),(21,135,-139,220,-15,'ffmm'),(24,20,-192,270,0,'cekg'),(29,49,-201,282,0,'ecgm'),(39,18,-206,270,0,'dcba')])
if partner==7:
 reaction('21',[(1,75,86,0,0,'baba'),(5,77,78,-18,19,'eack'),(10,93,95,-39,32,'Fomm'),(13,72,124,-65,9,'efmk'),(16,22,139,-90,0,'ecbg'),(22,44,145,-82,0,'eckb'),(29,19,146,-90,0,'acbb')])
 reaction('22',[(1,75,86,0,0,'bcba'),(5,98,66,24,-31,'Akbg'),(9,167,47,58,-12,'agkq'),(13,173,-30,131,8,'eeqn'),(16,105,-88,207,-3,'Ffnk'),(18,23,-129,270,0,'Ccgm'),(24,44,-141,283,-6,'ggkg'),(31,20,-146,270,0,'acbb')])
 reaction('51',[(1,75,86,0,0,'abba'),(7,73,72,19,17,'gcbb'),(12,103,65,-12,26,'megn'),(16,118,83,-50,23,'hbkk'),(22,20,113,-90,0,'Cekg'),(26,44,116,-83,0,'agbm'),(36,20,116,-90,0,'acba')])
 reaction('52',[(1,75,86,0,0,'bcba'),(7,99,69,15,59,'mbkg'),(12,163,31,43,106,'gbkn'),(18,172,-55,-5,166,'nFmn'),(22,126,-138,-45,179,'eoog'),(26,21,-186,-90,180,'Cckm'),(32,48,-202,-74,180,'Agbg'),(38,21,-206,-90,180,'ccba')])
if partner==11:
 reaction('21',[(1,71,86,0,0,'abba'),(4,84,81,11,-23,'mtgk'),(9,116,114,-37,-18,'cokn'),(13,68,161,-72,8,'pfmm'),(15,22,184,-90,0,'ocbg'),(21,49,201,-79,0,'Cgmk'),(30,20,206,-90,0,'dcba')])
 reaction('22',[(1,71,86,0,0,'bgba'),(6,101,71,21,20,'mgkm'),(10,160,42,56,37,'cekn'),(13,194,-12,146,18,'ccnn'),(16,106,-85,214,0,'fcng'),(18,21,-129,270,0,'ccgm'),(25,52,-142,280,0,'efmb'),(33,20,-146,270,0,'ccba')])
 reaction('51',[(1,71,86,0,0,'gaba'),(5,82,73,12,14,'acbg'),(10,106,74,4,-9,'bgnk'),(14,108,86,-34,-25,'Ignn'),(20,20,109,-90,0,'ecbm'),(24,45,115,-79,0,'ckmg'),(33,20,116,-90,0,'ccba')])
 reaction('52',[(1,71,86,0,0,'agba'),(7,126,69,18,11,'ecmg'),(12,203,44,74,25,'caqn'),(17,228,-3,143,-6,'ggnk'),(22,138,-131,218,2,'eonn'),(25,20,-183,270,0,'cokm'),(31,58,-199,281,-6,'aemg'),(42,20,-206,270,0,'ccba')])
if partner==8:
 reaction('21',[(1,75,86,0,0,'gbba'),(5,75,79,7,-22,'eggg'),(9,95,88,-26,-11,'oakn'),(13,78,113,-54,13,'efnm'),(16,20,133,-90,0,'eobg'),(21,52,143,-73,0,'Cfkm'),(31,20,146,-90,0,'ccba')])
 reaction('22',[(1,75,86,0,0,'bgba'),(5,108,64,27,17,'gckm'),(9,161,32,73,-2,'gekq'),(12,191,-14,145,8,'cbnn'),(16,118,-90,218,-6,'efmk'),(18,20,-130,270,0,'eckm'),(24,46,-141,276,0,'ogmg'),(31,19,-146,270,0,'dcbb')])
 reaction('51',[(1,75,86,0,0,'acba'),(7,85,69,7,19,'bgkn'),(12,112,71,-6,26,'eeqn'),(16,143,87,-42,8,'Ffmn'),(20,81,101,-74,-12,'cogk'),(22,21,110,-90,0,'eckk'),(27,46,115,-78,0,'acgm'),(38,19,116,-90,0,'dcbb')])
 reaction('52',[(1,75,86,0,0,'agba'),(6,93,63,19,-39,'gbkg'),(12,166,37,89,-56,'ecqn'),(17,184,-42,169,-18,'fekk'),(22,135,-137,229,4,'Ionn'),(25,18,-188,270,0,'Ceog'),(30,47,-201,281,0,'ocmg'),(39,18,-206,270,0,'ccba')])

