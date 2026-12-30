# Second acting pass against T14–15, T28–29, T42–43, T56–57, T70–71, T84–85.
def repoint(id):
 global active
 active=next(r for r in index if r['id']==id)
if N==6:
 repoint('51')
 pose(3,16,-10,8,7,(44,-8,24),(-39,2,30),lf=(-3,0,-21,0,27),rf=(2,0,21,0,-18),cl=-.82,force=.36,roll=-9)
 repoint('87')
 pose(8,27,13,18,-48,(20,-8,59),(-32,-22,32),lf=(0,0,-24,0,16),rf=(0,0,26,0,-8),force=1,cl=-.73,lean=-12)
 pose(15,26,14,13,-8,(8,-12,76),(-9,-3,73),lf=(0,0,-24,0,16),rf=(0,0,26,0,-8),force=1,cl=-.89,roll=18)
 pose(24,10,9,-6,31,(39,-11,30),(-10,39,64),lf=(0,0,-20,0,10),rf=(0,0,26,0,-8),force=1,cl=-.82,glance=-11)
 pose(40,17,16,-10,4,(69,-11,4),(-75,-7,2),lf=(0,0,-22,0,27),rf=(0,0,30,0,-15),force=1,cl=-.76,gear=34,glance=11)
if N==7:
 repoint('35')
 vec(2,'umbrella',[53,2,-2]);vec(5,'umbrella',[57,-3,-8])
 write(5,'umbrella.Open',.07)
 repoint('68')
 write(6,'umbrella.Open',.11);vec(6,'umbrella',[58,4,-3])
 pose(6,15,2,4,-36,(41,29,62),(-56,-19,-8),lf=(0,0,28,0,9),rf=(0,0,-27,0,-18),force=1,cl=.26,glance=-12,roll=-6)
 vec(6,'IK_Arm_L',[-13,-5,-20])
 repoint('87')
 pose(35,11,9,-7,-34,(37,45,49),(-22,-2,26),lf=(0,0,24,0,15),rf=(1,39,-14,43,-9),force=1,glance=-20)
 vec(35,'IK_Arm_L',[-12,-8,-26]);write(35,'umbrella.Open',.29)
 write(21,'umbrella.Open',.49)
if N==8:
 repoint('53')
 pose(2,10,4,10,-28,(70,1,14),(-54,26,13),lf=(4,55,36,11,22),rf=(0,16,-24,28,-9),force=.65,glance=32)
 pose(7,9,10,-11,-23,(67,-7,6),(-50,26,22),lf=(0,45,92,-53,6),rf=(2,44,-32,48,-7),force=1,glance=24,lean=7)
 repoint('73')
 pose(5,9,2,-26,26,(65,9,-8),(-42,30,27),lf=(0,29,-15,35,11),rf=(0,54,88,-51,-11),force=1,lean=-12,glance=19)
 for t in (22,23):pose(t,11,-1,1,-7,(87,17,4),(-86,18,9),lf=(0,62,42,11,9),rf=(3,11,-19,9,-5),cl=.68,force=.28,glance=5)
 repoint('87')
 pose(7,12,12,8,26,(37,-8,27),(-17,42,48),lf=(3,0,14,4,17),rf=(2,25,-26,37,-13),force=1,glance=-12)
 pose(23,11,6,-15,-27,(72,-10,-8),(-43,23,29),lf=(4,84,94,-66,7),rf=(-2,12,-21,30,-14),force=1,lean=16,glance=12)
 pose(34,12,6,-6,36,(58,28,16),(-29,30,51),lf=(4,36,-25,44,19),rf=(0,53,89,-62,-7),force=1,cl=-.67)
 pose(50,16,9,18,-14,(40,21,4),(-34,32,26),lf=(5,17,65,-31,11),rf=(2,53,-29,38,-7),force=1,glance=15)
if N==9:
 repoint('35')
 pose(4,14,-5,4,-21,(37,-16,44),(-40,-22,13),lf=(0,0,16,0,9),rf=(0,0,-13,0,-11),cl=.23)
 disc(12,33,17,91,18);disc(13,31,14,102,38)
 repoint('67')
 disc(4,23,43,144,138);disc(8,14,94,172,218)
 repoint('87')
 pose(8,21,12,19,-45,(27,-6,55),(-36,-16,12),lf=(0,0,23,0),rf=(0,0,-19,0),force=1,gear=.22,lean=-6)
 pose(15,18,10,13,37,(51,-8,6),(-21,3,77),lf=(0,0,23,0),rf=(0,0,-19,0),force=1,gear=.44,roll=-17)
 pose(26,10,4,-8,32,(35,-14,26),(-18,42,64),lf=(0,0,23,0),rf=(0,0,-19,0),glance=-12,gear=1,force=1)
 vec(26,'pen',[-34,0,4])
 pose(43,28,12,27,25,(11,-20,71),(-14,0,83),lf=(0,0,28,0),rf=(0,0,-28,0),force=1,roll=16)
if N==10:
 repoint('35')
 pose(3,22,14,29,26,(40,-17,10),(-24,2,54),lf=(0,0,-35,0,17),rf=(1,0,31,0,-7),force=1,cl=-.63)
 pose(9,18,12,21,9,(38,-14,5),(-28,4,49),lf=(0,0,-33,0,17),rf=(1,0,30,0,-7),force=.6,cl=-.41)
 repoint('67')
 pose(2,24,-12,-10,21,(26,1,36),(-30,-5,46),lf=(2,0,-26,0,17),rf=(0,0,39,-7,-9),force=1)
 pose(14,15,0,9,26,(39,-9,31),(-21,3,65),lf=(1,0,-19,0),rf=(0,0,25,0),cl=-.6)
 repoint('87')
 pose(7,25,16,27,44,(26,-14,30),(-28,-3,66),lf=(0,0,-31,0),rf=(0,0,36,0),force=1,cl=-.72)
 pose(20,11,8,6,36,(26,-8,34),(-9,33,61),lf=(1,0,-16,0),rf=(0,40,30,16),force=1,cl=-.87)
 pose(31,22,10,18,-6,(-9,-3,76),(12,23,54),lf=(0,0,-29,0),rf=(0,0,29,0),force=1,cl=-.91)
 pose(47,19,11,10,14,(20,2,79),(-24,6,82),lf=(0,0,-31,0),rf=(0,0,31,0),force=1,cl=-.9)
if N==11:
 repoint('68')
 pose(8,37,5,-8,-28,(28,12,45),(-49,-25,2),lf=(3,9,79,-17,12),rf=(2,0,-18,0,-16),force=1,cl=.27)
 repoint('87')
 pose(18,17,8,10,-34,(26,15,79),(-40,1,31),lf=(0,0,-17,0),rf=(1,0,23,0),force=1,cl=.37)
 pose(37,21,11,20,0,(-10,-10,66),(8,19,80),lf=(1,0,-18,0),rf=(0,0,26,0),force=1,cl=.28)
 pose(51,10,6,-12,-22,(51,14,11),(-47,21,7),lf=(4,83,91,-65,13),rf=(2,0,-18,0,-14),force=1,cl=.47,glance=11)


if N==7:
 # Enter with handle oblique across the shoulder and follow the back.
 for id,t in [('22',7),('C22',1)]:
  repoint(id)
  pos(t,'IK_Arm_R',np.array([-13,117,63])-P['wrist_R'])
  pos(t,'IK_Arm_L',np.array([18,107,71])-P['wrist_L'])
  vec(t,'umbrella',[58,-16,6]);vec(t,'IK_Arm_L',[-8,6,-8])
 repoint('C22');vec(6,'umbrella',[17,-8,26])

# Sole pass. Keep the planted foot in its own lane during sweeps and
# carry the braking boot through the slide instead of returning to neutral.
def boot_key(t,side,x,h,z,pitch=0,yaw=None):
 s='_'+side
 pos(t,'IK_Leg'+s,[x,h,z]);pos(t,'PV_Leg'+s,[1.3*x,h*.88,1.25*max(z,0)])
 vec(t,'IK_Leg'+s,[pitch,yaw if yaw!=None else 9 if side=='L' else -9,0])
 vec(t,'toe'+s,[-pitch*.25,0,0])
if N==6:
 repoint('68')
 for t,x,h,z,p in [(2,-4,6,7,4),(4,-12,15,-14,12),(6,-23,20,12,1),(7,-24,17,38,-8),(9,9,12,70,-18),(13,-10,14,59,-12),(17,-5,7,25,-6)]:
  boot_key(t,'R',x,h,z,p)
 for t in (4,7,9,13):boot_key(t,'L',0,0,-17,0,18)
 repoint('B10')
 for t in (4,7,11):boot_key(t,'R',0,0,19)
 boot_key(4,'L',1,15,19,-8);boot_key(7,'L',2,15,72,-20)
 repoint('20');boot_key(2,'R',0,3,12);boot_key(4,'R',-4,10,-8,9)
 repoint('72');boot_key(3,'R',-3,9,-5,2)
if N==9:
 repoint('A10')
 boot_key(6,'L',6,10,58,-10);boot_key(8,'L',5,13,47,-7);boot_key(9,'L',2,10,34)
 for t in (4,6,9):boot_key(t,'R',0,0,-14)
 repoint('19');boot_key(15,'R',-4,8,18,1);boot_key(17,'R',-3,12,3,6);boot_key(18,'R',-1,5,-7)
if N==10:
 repoint('35')
 for t,l,r in [(2,-26,25),(6,-35,32),(14,-26,28),(19,-21,22)]:
  boot_key(t,'L',0,0,l,0,17);boot_key(t,'R',1,0,r,0,-7)
 repoint('87')
 boot_key(12,'L',2,0,-16);boot_key(15,'L',2,0,-16)
 boot_key(15,'R',-4,13,24,7)
 repoint('34');boot_key(4,'R',-2,11,0,7)
 repoint('44');boot_key(4,'L',4,9,16,-5);boot_key(4,'R',0,0,18)
 boot_key(7,'L',5,17,58,-14)
 repoint('49');boot_key(3,'R',-3,10,3,3)
 repoint('70');boot_key(3,'R',-4,9,-4,8);boot_key(5,'R',-2,4,22,0)

# V3 boards. Keep design contacts fixed, stagger recovery and load on the support leg.
if N==6:
 repoint('C51')
 pose(8,29,5,13,-23,(22,-8,68),(-21,-11,67),lf=(0,0,-17,0,21),rf=(0,0,19,0,-11),force=.94,roll=22)
 pose(16,3,-1,-11,-3,(29,25,53),(-26,24,57),lf=(0,0,-17,0,20),rf=(0,0,19,0,-10),force=.96,glance=-9)
 repoint('87')
 pose(25,8,10,-7,32,(40,-13,29),(-9,43,64),lf=(0,0,-20,0,10),rf=(0,0,26,0,-8),force=.91,cl=-.74,glance=-10)
if N==7:
 repoint('35')
 write(2,'umbrella.Open',0)
 vec(2,'IK_Arm_L',[-8,-6,-13])
 repoint('68')
 pose(24,13,-2,5,-11,(32,-25,24),(-22,0,32),lf=(0,0,22,0),rf=(0,0,-19,0),glance=-14)
 vec(24,'umbrella',[70,2,-3]);write(24,'umbrella.Open',0)
 repoint('87')
 pos(7,'IK_Arm_R',np.array([-64,130,-17])-P['wrist_R'])
 vec(21,'umbrella',[63,2,-3])
 for t,v in [(7,0),(21,.50),(35,.29),(51,.03)]:write(t,'umbrella.Open',v)
if N==8:
 repoint('53')
 for t,w in [(2,1),(7,.87)]:tools_at(t,w,.74,0,-23,9)
 repoint('73')
 tools_at(22,.71,.25,0,-7,11)
 repoint('87')
 for t,w in [(7,.88),(23,1),(34,.54),(50,.07)]:tools_at(t,w,.87,0,-10,11)
if N==9:
 repoint('35')
 disc(4,0,0,0,rel=0)
 repoint('67')
 disc(6,18,71,159,178)
 repoint('87')
 vec(15,'pen',[9,7,-10]);vec(23,'pen',[-16,0,-5]);vec(27,'pen',[-39,2,4])
 vec(43,'scroll',[0,-1,1]);pos(43,'unroll',[0,0,0])
if N==10:
 repoint('67')
 pose(4,21,-7,-4,23,(27,1,36),(-23,-4,49),lf=(2,0,-26,0,17),rf=(0,0,39,-5,-9),force=.76)
 repoint('87')
 pose(48,21,12,12,12,(22,1,81),(-24,4,83),lf=(0,0,-31,0),rf=(0,0,31,0),force=.94,cl=-.89)
if N==11:
 repoint('35')
 pose(13,12,3,7,14,(26,12,43),(-32,7,47),lf=(0,0,-17,0),rf=(0,0,22,0),cl=.24,force=.23)
 repoint('68')
 boot_key(2,'R',0,0,-18,0,-27)
 pos(2,'IK_Arm_R',np.array([-42,142,14])-P['wrist_R'])
 repoint('87')
 pose(52,10,7,-13,-22,(52,13,10),(-47,21,7),lf=(4,84,92,-64,13),rf=(2,0,-18,0,-14),force=.89,cl=.45,glance=11)

# B06, protect the right tusk at the transition into the downward kick.
if N==6:
 repoint("B06")
 head=keys["CTL_head.rx"]
 head[active["start"]+13]-=6.5

# T76.21 catch the lower wrist. Bring the elbows in before the forward roll.
# Keep the confirmation entry independent so the preceding 88 recovery is unchanged.
if N==10:
 for code,frame in [('21',5)]:
  repoint(code)
  for side in ('L','R'):
   s=active['start']+frame-1
   keys['CTL_IK_Arm_'+side+'.ty'][s]-=15 if side=='L' else 12
   keys['CTL_IK_Arm_'+side+'.tz'][s]+=5
   keys['CTL_PV_Arm_'+side+'.ty'][s]-=6

# Follow-through and silhouettes, in centimetres or degrees at design frames.
# Touch only explicit author keys. No retiming, root motion or changes to hit events.
def accent(code,t,**channels):
 repoint(code)
 k=active['start']+t-1
 for channel,delta in channels.items():
  node,attr=channel.rsplit('_',1)
  d=keys['CTL_'+node+'.'+attr]
  d[k]+=delta
if N==6:
 # Keep the elbow and cable outside the raised boot through the heel drop.
 for t,dx,dy in [(14,-6,2),(17,-17,4),(21,-11,3)]:
  accent('B06',t,IK_Arm_R_tx=dx,IK_Arm_R_ty=dy,PV_Arm_R_tx=dx)
 accent('51',3,IK_Arm_L_tz=-4,IK_Arm_R_tz=-5)
 accent('C51',16,head_rx=-3,chest_rx=-2)
 accent('87',8,head_ry=6,head_rx=-5,chest_ry=-3)
 accent('87',15,IK_Arm_L_tx=12,IK_Arm_R_tx=-12,IK_Arm_L_ty=3)
 accent('87',24,IK_Arm_R_tx=-5,IK_Arm_R_tz=4)
 accent('83',30,chest_ry=-7,IK_Arm_R_tz=6)
 # Keep the palm outside the tusk when crossing the chin on the return.
 accent('85',7,IK_Arm_L_tx=17,IK_Arm_R_tx=-17)
 # Lift from outside both whiskers and let the forearm pass forward of the left tusk.
 accent('87',20,IK_Arm_L_tz=16,IK_Arm_L_tx=6,PV_Arm_L_tx=7)
 accent('87',25,IK_Arm_R_tx=-10,PV_Arm_R_tx=-10)
 accent('87',29,IK_Arm_R_tx=-17,PV_Arm_R_tx=-20)
 accent('85',15,IK_Arm_L_tx=17,IK_Arm_R_tx=-15,PV_Arm_L_tx=16,PV_Arm_R_tx=-15)
 accent('85',20,IK_Arm_L_tx=22,IK_Arm_L_tz=6,PV_Arm_L_tx=22)
 accent('85',24,IK_Arm_L_tx=6,PV_Arm_L_tx=6)
 accent('85',35,IK_Arm_L_tx=9)
 accent('85',29,IK_Arm_L_tx=13,IK_Arm_L_ty=3,IK_Arm_R_ty=3,IK_Arm_R_tz=45,IK_Arm_R_tx=-11,head_rx=-6)
if N==7:
 accent('35',5,IK_Arm_L_tx=4,IK_Arm_L_ty=3)
 accent('68',6,IK_Arm_L_tz=5,IK_Arm_L_ty=-3)
 accent('87',7,IK_Arm_R_tx=-9,IK_Arm_R_ty=6)
 accent('87',21,umbrella_rx=-6)
 accent('83',28,IK_Arm_L_tz=6,head_ry=4)
 accent('85',27,IK_Arm_L_ty=6,head_rx=-8,chest_rx=-3)
if N==8:
 accent('53',2,head_rx=9)
 accent('53',7,IK_Leg_L_ty=-6,IK_Leg_L_rx=4)
 accent('73',5,spine_rx=-5,chest_rx=-3,head_rx=4)
 for f in (22,23):accent('73',f,IK_Arm_L_ty=8,IK_Arm_R_ty=-8)
 accent('87',7,IK_Arm_R_tz=9,IK_Arm_R_ty=3)
 accent('87',34,IK_Arm_L_ty=6,IK_Arm_R_ty=6,head_rx=-5)
 accent('83',27,spine_ry=6,IK_Arm_L_tx=7)
 accent('85',30,head_rx=6,IK_Arm_R_tx=-9)
if N==9:
 accent('35',4,IK_Arm_L_rx=-6,head_rx=5)
 repoint('67')
 disc(4,23,53,144,138);disc(6,18,76,159,178)
 accent('87',15,IK_Arm_R_ty=7,IK_Arm_L_tx=4)
 accent('87',26,IK_Arm_R_ty=-3,head_rx=-4)
 accent('83',28,IK_Arm_L_tx=6,chest_ry=-4)
 accent('85',22,head_rx=-7,IK_Arm_L_ty=6)
if N==10:
 accent('35',9,head_rx=-4)
 accent('67',2,IK_Arm_R_tx=-6,IK_Arm_R_tz=-4)
 accent('67',14,IK_Arm_R_tz=5,IK_Arm_L_ty=4)
 accent('87',7,IK_Leg_R_tz=6,PV_Leg_R_tz=7.5)
 accent('87',31,IK_Arm_L_ty=-5,IK_Arm_R_ty=4)
 accent('83',27,chest_rx=4,IK_Arm_R_tz=7)
 accent('85',29,IK_Arm_L_ty=8,head_rx=-5)
if N==11:
 accent('35',7,IK_Arm_R_tz=4)
 accent('68',2,IK_Arm_R_ty=8)
 accent('87',18,IK_Arm_R_tz=10,IK_Arm_R_ty=-6)
 accent('87',37,IK_Arm_L_ty=-5,IK_Arm_R_ty=5)
 accent('83',38,IK_Arm_R_tz=6,IK_Arm_L_tx=5)
 accent('85',35,IK_Arm_L_ty=9,head_rx=-7)
