def tools_at(t,gear,power,roll,y,b):
 if N==8:
  for g,s in [(1,'_L'),(-1,'_R')]:
   for j in range(1,4):
    vec(t,'wing0'+str(j)+s,[gear*(7+power*6)+b*.12,g*24*(1-gear)-y*.12,g*((10-j)*gear-34*(1-gear)+power*(j-1)*3)])
   vec(t,'heel_fin'+s,[-19*power-6*gear,0,0])
  vec(t,'hook_R',[17*power,y*.2,-roll*.2])
 if N==11:
  for j,nm in enumerate(('tassel_L','tassel_mid','tassel_R','hair_ponytail')):
   vec(t,nm,[power*(11+j*4),-y*.48,(-1)**j*power*9]);vec(t,nm+'End',[power*14,-y*.15,-roll*.29])
  for g,nm in [(1,'blue_drum_L'),(-1,'red_drum_R')]:
   vec(t,nm,[0,0,g*power*27]);pos(t,nm,[0,0,0]);write(t,nm+'.Exchange',0)
 if N==7:
  write(t,'umbrella.Open',gear)
  vec(t,'IK_Arm_L',[-12+roll*.38,-8,-17-15*gear])
  id=active['id']
  pitch=21+b*.36+power*14
  if t in active['at']:
   pitch=104 if id in ('A14','36','67','73','79','83','B14','63') else 121 if id in ('41','38','44','70','77','80','84','B12') else 44 if id in ('A09','31','68','71','81','85','B08') else 77
   if id=='87':pitch={7:100,13:82,21:68,35:44,51:108}[t]
  if id=='68' and t>=16:pitch=76
  if id in ('59','60'):pitch=29+gear*32
  vec(t,'umbrella',[pitch-roll*.28,roll*.17,-gear*3])
  vec(t,'lamp',[8*power,0,y*.18])
  vec(t,'pin',[0,-.18*y,0])
  vec(t,'cape',[power*13,0,-.18*y])
  for g,s in [(1,'_L'),(-1,'_R')]:vec(t,'mantle'+s,[0,0,g*power*4])
 if N==10:
  for s in ('_L','_R'):
   vec(t,'rotor'+s,[0,0,0]);vec(t,'heel_wheel'+s,[0,0,0]);vec(t,'heel_brake'+s,[-17*gear,0,0])
  vec(t,'brake_L',[-18*(1-gear),0,0])
  for j in range(1,5):vec(t,'cooler_'+str(j),[max(0,min(33,gear*51-j*4)),0,0])
 if N==9:
  vec(t,'scroll',[0,-15*gear,-roll*.32*gear])
def tools_finish(id,n,at):
 if N==10:
  spin=0;prior=0;last=0
  for i in range(1,n+2):
   start=active['start']
   table=keys['CTL_brake_L.rx']
   if start+i-1 not in table:continue
   released=1+table[start+i-1]/18
   speed=24*released+(7 if i in at else 0)
   if id=='67' and i>=2 or id=='87' and i>=47:speed=0
   spin+=(i-last)*(speed+prior)*.5
   prior=speed;last=i
   for s in ('_L','_R'):
    vec(i,'rotor'+s,[spin,0,0]);vec(i,'heel_wheel'+s,[spin*1.45,0,0])
 if N==11:
  if id=='41':
   for g,nm in [(1,'blue_drum_L'),(-1,'red_drum_R')]:
    for i,w in [(1,0),(8,0),(11,.48),(14,1),(18,1),(21,.48),(24,0),(31,0)]:
     write(i,nm+'.Exchange',w)
  for nm in ('red_drum_R','blue_drum_L'):
   write(1,nm+'.Press',0);write(n+1,nm+'.Press',0)
  for j,t in enumerate(at):
   if active['kind'][0] in '势移设架投拆' or id in ('76','77') and j==1:continue
   if id.startswith(('A','B')) and id[-2:] in ['04','05','06','10','11','12','16','17','18']:continue
   if id in ('27','28','38','43','44','55','68','77') or id in ('34','58','87','88') and j==len(at)-1:continue
   nm=('blue_drum_L' if (id.startswith('B') or id in ('41','70','71','72','76'))^(j%2==1) else 'red_drum_R')
   if id=='87':nm=['red_drum_R','red_drum_R','blue_drum_L','red_drum_R','blue_drum_L','red_drum_R'][j]
   for dt,v in [(-1,0),(0,.23),(2,-.045),(4,0)]:
    if 1<=t+dt<=n:write(t+dt,nm+'.Press',v)
 if N==9:flight(id,n,at)
 if id in ('S04','S05'):
  vec(3,'head',[-24,-23,14])
 if id=='S14':
  for t,p in [(1,0),(10,36),(19,123),(28,222),(36,304),(44,354),(51,360)]:
   vec(t,'root',[p,0,0])
 if id in ('S18','S19','S20','S21','S22','S23','S15','S13','S12'):
  spin={'S18':[(1,0),(8,-18),(15,-46),(23,-74),(32,-90),(36,-84),(40,-90)],
        'S19':[(1,0),(10,14),(18,45),(25,79),(33,90)],'S20':[(1,-90)],'S21':[(1,90)],
        'S22':[(1,-90),(10,-84),(19,-59),(28,-33),(36,-11),(47,0)],
        'S23':[(1,90),(12,85),(25,50),(34,24),(45,0)],
        'S15':[(1,-90),(6,-75),(12,-58),(23,-72),(32,-90)],
        'S13':[(1,0),(7,-25),(16,-43),(28,-68),(37,-81),(45,-90)],
        'S12':[(1,0),(8,-13),(17,-26),(31,-17),(42,-8),(49,0)]}[id]
  for t,p in spin+[(n+1,spin[-1][1])]:vec(t,'root',[p,0,0])
def bookend():
 # Hold non-keyed auxiliaries at bind between neighbouring takes.
 for key,d in keys.items():
  for r in index:
   start=r['start'];end=start+r['total']
   if start not in d:d[start]=0
   if end not in d:d[end]=0

def flight(id,n,at):
 paths={
 '36':[(9,32,111,87),(13,23,108,143),(22,6,103,278),(31,0,98,404)],
 '41':[(1,23,108,143),(5,19,104,197),(11,8,65,244),(25,-9,28,383)],
 '47':[(11,36,151,85),(19,20,201,172),(34,0,292,330)],
 '53':[(9,40,77,88),(18,25,30,181),(22,15,10,223),(29,0,9,289)],
 '61':[(1,0,72,351),(5,-4,83,387),(11,0,88,344),(26,17,94,168)],
 '64':[(1,0,61,283),(6,9,63,236),(13,29,138,119),(19,35,124,73),(21,34,112,64)],
 '70':[(1,8,65,244),(5,3,54,267),(15,-11,56,408),(24,0,61,478)],
 '71':[(1,8,65,244),(5,2,49,271),(11,-5,132,289),(25,0,301,346)],
 '73':[(1,0,88,344),(6,4,93,289),(16,18,86,174),(27,33,102,72)],
 '74':[(1,0,88,344),(7,7,44,283),(11,10,14,233),(30,32,14,47)],
 '75':[(1,0,88,344),(4,0,86,305),(5,0,80,293),(18,0,63,213)],
 '80':[(8,35,40,77),(13,24,12,162),(19,8,12,240),(31,8,12,240)],
 '82':[(7,36,137,83),(17,8,142,209),(28,0,141,341)],
 '84':[(10,31,32,79),(15,22,13,137),(24,8,13,240),(37,0,12,535)],
 '85':[(9,39,169,77),(16,21,235,137),(21,14,248,193),(29,4,179,262),(35,0,87,328)]}
 if id not in paths:return
 seq=paths[id]
 for plug,d in keys.items():
  if plug.startswith('CTL_disc.'):
   for t in range(active['start'],active['start']+n+1):d.pop(t,None)
 if seq[0][0]>1:
  disc(1,0,0,0,rel=0);disc(seq[0][0]-1,0,0,0,rel=0)
 for t,x,y,z in seq:disc(t,x,y,z,(t-seq[0][0])*18)
 if id=='64':disc(22,0,0,0,spin=360,rel=0);disc(n+1,0,0,0,spin=360,rel=0)

