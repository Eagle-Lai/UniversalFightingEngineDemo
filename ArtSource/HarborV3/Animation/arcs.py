# Resolve near-shoulder poles before evaluating palm twist. Work on local
# controls, never change cut length, hit schedule, or an adjacent take.
def arc_pass():
 import csv
 risks=list(csv.reader((D/'QA/位移复查.csv').open(encoding='utf-8-sig')))[1:]
 for row in index:
  code=row['id'];start=row['start'];end=start+row['total']
  if code in ['AS00','AS01','BS00','BS01','AS02','BS02','AS03','BS03','S20','S21']:
   for channel in keys:
    if not c.keyframe(channel,q=True,kc=True):continue
    for edge in (start,end):
     c.keyTangent(channel,t=(edge,edge),itt='flat',ott='flat')
  for k,pre,post,b,*_ in risks:
   if k!=row['key'] or b=='rope12':continue
   t=start+int(pre)-1
   leg=b.startswith(('toe','knee','ankle','heel'))
   side='L' if b in ['rib0','unroll'] else b[-1]
   part=('Leg_' if leg else 'Arm_')+side
   channels=['CTL_'+prefix+part+'.t'+ax for prefix in ('IK_','PV_') for ax in 'xyz']
   if b=='rib0':channels+=['CTL_umbrella.r'+ax for ax in 'xyz']+['CTL_umbrella.Open']
   if b=='unroll':channels+=['CTL_scroll.r'+ax for ax in 'xyz']+['CTL_unroll.t'+ax for ax in 'xyz']
   if leg:channels+=['CTL_IK_'+part+'.rx']
   if b=='unroll':channels+=['CTL_'+c1+'.r'+a for c1 in ('chest','spine','pelvis') for a in 'xyz']
   if b=='unroll' and code=='A01':channels+=['CTL_IK_Arm_R.t'+a for a in 'xyz']+['CTL_PV_Arm_R.t'+a for a in 'xyz']
   if b=='brake_L' and code=='B16':channels+=['CTL_IK_Leg_R.t'+a for a in 'xyz']+['CTL_IK_Leg_R.rx']+['CTL_IK_Leg_L.t'+a for a in 'xyz']+['CTL_IK_Leg_L.rx']
   if b.startswith(('elbow','brake','rotor','index','middle','little')):
    channels+=['CTL_chest.ry','CTL_spine.ry','CTL_pelvis.ry']
   extra={'06_LanShan_43':22,'06_LanShan_75':30,'09_MoChao_A13':27,'10_ChiLun_70':33}.get(k,0)
   for ch in channels:
    if not c.objExists(ch):continue
    raw=np.array([c.getAttr(ch,time=int(np.clip(i,start,end))) for i in range(t-7,t+9)])
    avg=np.convolve(raw,[.05,.12,.2,.26,.2,.12,.05],'same')
    for j in range(3,13):
     tm=t-7+j
     if not start<=tm<=end:continue
     weight=min(1,(5-abs(j-7.5))/2.7)
     if tm==end or tm==start and t!=start:continue
     v=raw[j]+weight*(avg[j]-raw[j])*(1.08 if b=='unroll' or N==10 and code in ('39','B16') else .9 if leg else .82)
     if extra and ch.endswith('Arm_'+side+'.tz') and 'IK_' in ch:v+=extra*weight
     if extra and ch.endswith('Arm_'+side+'.tx') and 'PV_' in ch:v+=weight*(19 if side=='L' else -19)
     c.setKeyframe(ch,t=tm,v=v,itt='auto',ott='auto')
   if not leg and not (N in (7,9) and side=='L'):
    d=keys['CTL_IK_Arm_'+side+'.rz'];ts=sorted(d)
    for tm in range(max(start,t-3),min(end,t+4)+1):d[tm]=float(np.interp(tm,ts,[d[z] for z in ts]))
arc_pass()

# Shoulder, knee and brake transitions. Entries are local action frame, control,
# fraction of anticipation/recovery blend. Keep the marked timing and the end cap.
def polish_transitions():
 edits={
  6:{'70':(1,'AL',.72),'71':(5,'AR',.79),'A06':(10,'AL',.7),'A14':(11,'AL',.78)},
  7:{'78':(15,'AR',.72),'81':(4,'AL',.6),'A09':(2,'AR',.74),'B08':(8,'AR',.65),'67':(1,'AL',.64)},
  8:{'B09':(14,'AL',.8),'45':(4,'AR',.73),'53':(1,'AR',.72)},
  9:{'71':(4,'AR',.79),'77':(11,'AR',.87),'38':(6,'AR',.7),'25':(7,'AR',.72),'85':(2,'AL',.56),'60':(1,'AL',.61)},
  10:{'67':(1,'brake',.73),'87':(48,'AL',.6)},
  11:{'68':(1,'AR',.8),'87':(54,'LL',.72)}
 }
 for row in index:
  spec=edits[N].get(row['id'])
  if spec is None:continue
  f,handle,strength=spec
  start=row['start'];end=start+row['total'];pivot=start+f-1
  if handle=='brake':
   plugs=['CTL_'+ctrl+'.r'+ax for ctrl in ('chest','spine','pelvis','head') for ax in 'xyz']
   plugs+=['CTL_pelvis.t'+ax for ax in 'yz']
  else:
   section='Arm_' if handle[0]=='A' else 'Leg_'
   plugs=['CTL_'+ctrl+section+handle[1]+'.t'+ax for ctrl in ('IK_','PV_') for ax in 'xyz']
  for plug in plugs:
   if not c.objExists(plug) or not c.keyframe(plug,q=True,kc=True):continue
   # Preserve the preceding dash recovery when changing the opening brake pose.
   if handle=='brake':c.keyTangent(plug,t=(start-2,start-2),itt='fixed',ott='fixed')
   def sample(t):return c.getAttr(plug,time=int(max(start,min(end,t))))
   samples=[sample(t) for t in range(pivot-7,pivot+9)]
   for t in range(max(start,pivot-3),min(end-1,pivot+5)):
    i=t-pivot+7;val=samples[i]
    weight=strength*min(1,(4.5-abs(i-7.5))/2.6)
    if t==start and handle!='brake':continue
    if t-start+1 in row['at']:weight=0
    if handle=='brake' and t==start:weight=1
    target=sum(w*v for w,v in zip([.09,.14,.17,.20,.17,.14,.09],samples[i-3:i+4]))
    c.setKeyframe(plug,t=t,v=val+weight*(target-val),itt='auto',ott='auto')
polish_transitions()

# Secondary follow-through as the forearms sweep past the whisker tips.
def clear_whiskers():
 for code,side,begin,end,roll in [('85','L',14,22,28),('85','R',13,17,-30),('87','R',27,30,-25)]:
  row=next(item for item in index if item['id']==code)
  plug='CTL_whisker_'+side+'.rz'
  samples=[]
  for frame in range(begin-5,end+7):
   t=row['start']+frame-1
   u=min(1.,(frame-begin+5.)/5.,(end+6.-frame)/6.)
   samples.append((t,c.getAttr(plug,time=t)+roll*u*u*(3.-2.*u)))
  for t,value in samples:c.setKeyframe(plug,t=t,v=value,itt='auto',ott='auto')
if N==6:clear_whiskers()

# Clear the right forearm at the top of the anchor lift. Keep the leading elbow
# outside the tusks throughout the F9 downward strike. Avoid snapping the pole.
def anchor_lift():
 def shape(code,channel,weights):
  row=next(x for x in index if x['id']==code)
  start=row['start']
  plug='CTL_'+channel
  times=sorted(weights)
  values=[]
  for t in range(times[0],times[-1]+1):
   a=max(x for x in times if x<=t);b=min(x for x in times if x>=t)
   u=(t-a)/float(b-a or 1)
   y=weights[a]+(weights[b]-weights[a])*u*u*(3-2*u)
   frame=t+start-1
   values.append((frame,c.getAttr(plug,time=frame)+y))
  for k,v in values:c.setKeyframe(plug,t=k,v=v,itt='auto',ott='auto')
 shape('85','whisker_R.rx',{8:0,13:-15,17:-15,23:0})
 shape('85','whisker_R.rz',{8:0,13:-10,17:-10,23:0})
 shape('A14','IK_Arm_R.tx',{1:0,3:-17,5:-16,8:-4,12:-9,15:-14,19:0})
 shape('A14','PV_Arm_R.tx',{1:0,4:-11,8:-4,14:-12,19:0})
 shape('A14','IK_Arm_L.tx',{3:0,5:6,7:32,9:50,11:29,14:0})
 shape('A14','PV_Arm_L.tx',{3:0,5:5,7:25,9:32,11:23,14:0})
 shape('A14','IK_Arm_L.ty',{4:0,7:-3,9:-6,11:-4,14:0})
 shape('A14','whisker_L.rz',{2:0,6:12,8:12,12:0})
 shape('A14','whisker_R.rz',{1:0,3:-14,6:-12,10:0})
if N==6:anchor_lift()

# Let the whisker tips trail the head through the wrist pass.
# Both fades have zero slope, including the return to the authored keys.
def whisker_follow():
 for code,channel,begin,end,delta in [('A14','whisker_L.ry',6,13,18.),('85','whisker_R.rz',11,18,-8.)]:
  row=next(r for r in index if r['id']==code)
  plug='CTL_'+channel
  values=[]
  for f in range(begin-3,end+4):
   t=row['start']+f-1
   u=min(1.,(f-begin+3.)/5.,(end+3.-f)/5.)
   values.append((t,c.getAttr(plug,time=t)+delta*u*u*(3.-2.*u)))
  for t,v in values:c.setKeyframe(plug,t=t,v=v,itt='auto',ott='auto')
if N==6:whisker_follow()

# A14 first hand change. The thumb brushes the whisker during the wind-up.
if N==6:
 row=next(r for r in index if r['id']=='A14')
 plug='CTL_whisker_R.rz'
 follow=[]
 for f in range(1,9):
  t=row['start']+f-1
  u=min(1.,(f-1.)/2.,(8.-f)/4.)
  follow.append((t,c.getAttr(plug,time=t)+9.*u*u*(3.-2.*u)))
 for t,v in follow:c.setKeyframe(plug,t=t,v=v,itt='auto',ott='auto')

# Thread the outside hand past the tusk on the second step. Sink the
# two wrists to the belt on F8 and recover outside the tips on a miss.
def harbor_grip():
 for code,end in [('19',19),('51',19)]:
  row=next(r for r in index if r['id']==code)
  for side in ('L',) if code=='19' else ('R','L'):
   sign=1 if side=='L' else -1
   deltas=(28.,0.,0.,23.8,0.,0.) if code=='19' else (5.*sign,-12.,1.,4.25*sign,-5.4,.25)
   plugs=['CTL_'+n+'Arm_'+side+'.t'+k for n in ('IK_','PV_') for k in 'xyz']
   curves=[]
   for f in range(1,end+1):
    t=row['start']+f-1
    u=min(1.,(f-1.)/(2. if code=='19' else 6.),(end-f)/5.)
    w=u*u*(3.-2.*u)
    for p,v in zip(plugs,deltas):
     if not v:continue
     dv=w*v
     # Lead the waist catch with the wrist rather than snapping from F4 to F5.
     if code=='51' and p.startswith('CTL_IK_Arm_') and p.endswith('.tz'):
      dv+={2:2.,3:6.,4:9.,5:3.,6:1.}.get(f,0.)
     curves.append((p,t,c.getAttr(p,time=t)+dv))
   for p,t,v in curves:c.setKeyframe(p,t=t,v=v,itt='auto',ott='auto')
if N==6:harbor_grip()

# Keep the jaw behind the leading shoulder. At confirmation the shoulders,
# grips, cable cuffs and eyes continue from the same reach as the throw.
def cradle_entry():
 def lay(id,start,end,fn):
  row=next(r for r in index if r['id']==id)
  keys=[]
  for f in range(start,end+1):
   t=row['start']+f-1
   for channel,dv in fn(f).items():
    p='CTL_'+channel
    keys.append((p,t,c.getAttr(p,time=t)+dv))
  for p,t,v in keys:c.setKeyframe(p,t=t,v=v,itt='auto',ott='auto')
 def ease(t):
  u=max(0.,min(1.,t))
  return u*u*(3.-2.*u)
 def body(w,h):
  z={'pelvis.tz':-23.*w,'spine.rx':-8.*w,'chest.rx':-8.*w,'head.rx':7.*w}
  for side,s in [('R',-1),('L',1)]:
   z['IK_Arm_'+side+'.tz']=-15.*w
   z['PV_Arm_'+side+'.tz']=-11.*w
   z['IK_Arm_'+side+'.tx']=s*(5.*h+7.*w)
   z['IK_Arm_'+side+'.ty']=-12.*h
   z['PV_Arm_'+side+'.tx']=s*(4.25*h+13.*w)
   z['PV_Arm_'+side+'.ty']=-5.4*h
  return z
 def enter(f):
  p=body(ease((f-1.)/5.)*ease((17.-f)/7.),0.)
  return {k:v for k,v in p.items()if k.endswith(('tx','tz','rx'))}
 lay('51',1,17,enter)
 lay('C51',1,10,lambda f:body(ease((10.-f)/8.),ease((9.-f)/8.)))
 lay('19',12,21,lambda f:{'whisker_R.rz':12.*ease((f-12.)/3.)*ease((21.-f)/3.),'whisker_R.ry':-22.*ease((f-12.)/3.)*ease((21.-f)/3.)})
if N==6:cradle_entry()

# Distribute the catch across the thorax and waist while keeping both IK grips.
def brace_harness():
 def roll(code,first,crest,hold,end,values):
  row=next(r for r in index if r['id']==code)
  keys=[]
  for f in range(max(1,first),end+1):
   t=row['start']+f-1
   u=max(0.,min(1.,(f-first)/(crest-first),(end-f)/(end-hold)))
   for ch,v in values.items():
    p='CTL_'+ch
    keys.append((p,t,c.getAttr(p,time=t)+v*u*u*(3.-2.*u)))
  for p,t,x in keys:c.setKeyframe(p,t=t,v=x,itt='auto',ott='auto')
 lean={'chest.rx':6.8,'spine.rx':3.8,'pelvis.rx':-7.2,'head.rx':-3.4}
 roll('51',1,4,10,15,lean)
 roll('C51',0,1,3,9,lean)
 roll('51',2,5,9,12,{'palm_R.rx':8.})
 roll('C51',0,1,2,6,{'palm_R.rx':8.})
 roll('51',8,10,12,15,{'palm_L.rx':11.,'palm_L.ry':10.,'palm_L.rz':-5.})
 roll('C51',1,2,4,7,{'palm_L.rx':8.0,'palm_L.ry':6.4,'palm_L.rz':-3.36})
 roll('C51',12,14,16,19,{'palm_R.rx':6.})
 roll('19',12,15,18,21,{'whisker_R.rx':-9.})
if N==6:brace_harness()

# Open the trailing foot into the catch. Preserve the loaded ankle at confirmation.
def heel_step():
 for code,begin,plant,push,close in [('51',1,6,14,22),('C51',0,1,6,13)]:
  row=next(r for r in index if r['id']==code)
  for f in range(max(1,begin),close+1):
   t=row['start']+f-1
   u=min(1.,(f-begin)/(plant-begin),(close-f)/(close-push))
   w=u*u*(3.-2.*u)
   h=math.sin(math.pi*u)**2
   for ch,v in [('IK_Leg_L.tz',-17.-35.*w),('IK_Leg_L.ty',4.5*h),('PV_Leg_L.tz',-17.*w)]:
    c.setKeyframe('CTL_'+ch,t=t,v=v,itt='auto',ott='auto')
if N==6:heel_step()

# Board timing is 1-based. Offset the grip and its pole together so the elbow
# leads into the accent. Endpoints outside the accent retain the original pose.
def board_accents():
 adjustments={}
 def accent(code,a,b,h,z,channels):
  row=next(r for r in index if r['id']==code)
  for ch,amount in channels.items():
   ref=(row['start'],row['total'],'CTL_'+ch)
   values=adjustments.setdefault(ref,{})
   for f in range(max(1,a),min(row['total']+int(N==7 and code=='C51'),z)+1):
    u=min(1.,(f-a)/(b-a),(z-f)/(z-h))
    values[f]=values.get(f,0.)+amount*u*u*(3.-2.*u)
 def arm(side,y,z,x=0.):
  return {k+'Arm_'+side+'.t'+axis:scale*value for k,scale in [('IK_',1.),('PV_',.64)] for axis,value in zip('xyz',(x,y,z)) if value}
 if N==6:
  accent('52',8,10,11,14,{'palm_L.rx':3.0})
 if N==10:
  accent('51',7,8,9,12,arm('L',-2.3,0.,-.7))
 if N==7:
  accent('35',0,2,3,7,{'chest.rx':5.,'head.rx':-3.,**arm('L',1.,5.)})
  accent('68',1,5,6,12,{'umbrella.rx':8.,**arm('L',-7.,1.)})
  accent('87',2,6,7,12,arm('L',1.,9.))
  accent('87',15,20,22,28,{'umbrella.rx':10.,**arm('L',-8.,6.)})
  accent('87',42,50,52,60,{'umbrella.rx':-9.,**arm('L',10.,1.),**arm('R',6.,0.)})
 if N==8:
  accent('53',0,2,4,9,{'wing01_L.rz':14.,'wing01_R.rz':-14.,'wing02_L.rz':6.,'wing02_R.rz':-6.})
  accent('53',3,7,8,13,{'IK_Leg_L.ty':-10.,'PV_Leg_L.ty':-6.,'IK_Leg_L.rx':5.})
  accent('73',1,5,6,11,{'IK_Leg_R.ty':-7.,'PV_Leg_R.ty':-4.})
  accent('73',12,19,20,23,{'chest.rx':-6.,**arm('R',-4.,-9.,-10.),**arm('L',-3.,-5.,9.)})
  accent('87',2,7,8,14,{**arm('R',7.,-3.),'chest.rx':-5.})
  accent('87',44,50,50,54,{**arm('R',-9.,4.)})
 if N==9:
  accent('35',6,11,13,18,arm('L',-7.,4.))
  accent('67',1,4,5,9,arm('L',-6.,0.))
  accent('67',8,12,13,19,arm('L',6.,7.))
  accent('87',2,7,8,12,{'chest.rx':4.,**arm('L',1.,7.)})
  accent('87',36,42,43,46,arm('L',6.,0.))
 if N==10:
  accent('35',0,3,4,8,{'chest.rx':4.,'head.rx':-3.,**arm('L',1.,5.,7.),**arm('R',-5.,1.)})
  accent('35',6,9,10,15,{'chest.rx':3.,'head.rx':-2.,**arm('L',-2.,1.,5.)})
  accent('67',9,14,15,20,{**arm('L',4.,-3.,6.),**arm('R',0.,-3.)})
  accent('87',1,4,5,8,{'chest.rx':3.,'head.rx':-2.,**arm('R',1.,2.)})
  accent('87',44,47,48,53,{**arm('R',9.,0.,-5.),**arm('L',5.,0.,5.)})
 if N==11:
  accent('35',1,6,8,11,arm('L',-12.,-8.,6.))
  accent('35',10,13,14,19,arm('L',8.,-10.,7.))
  accent('68',0,2,3,6,{'spine.rx':6.,'head.rx':-5.})
  accent('68',4,8,8,11,{**arm('R',7.,3.,-3.)})
  accent('87',1,6,8,13,arm('L',-9.,0.,5.))
  accent('87',13,17,19,26,arm('R',-6.,-6.,-4.))
  accent('87',31,36,38,43,{**arm('L',-5.,0.,4.),**arm('R',5.,0.,-4.)})
 # Keep the returning forearm clear of the face, straps and carried equipment.
 if N==6:
  accent('53',7,10,16,22,arm('L',6.,5.,8.))
  accent('83',15,21,30,38,{**arm('L',-27.,-13.,35.),'palm_L.rx':5.})
  accent('83',28,31,35,38,{'palm_L.rx':10.,'palm_L.ry':10.,'palm_L.rz':-5.})
  accent('83',10,13,15,18,{'whisker_L.rz':22.})
 if N==7:
  accent('C51',13,19,49,55,arm('R',0.,5.,-4.))
  accent('C51',41,47,49,53,arm('R',2.,2.,-7.))
 if N==8:
  accent('87',50,54,63,71,arm('L',13.,10.,14.))
 if N==9:
  accent('87',2,6,10,15,arm('R',0.,4.,-8.))
  accent('87',43,47,63,72,arm('R',-6.,15.,-4.))
 if N==10:
  accent('68',4,8,13,19,arm('R',6.,9.,-8.))
  accent('87',21,27,34,41,arm('R',12.,-9.,-13.))
 if N==11:
  accent('87',51,54,62,69,arm('R',0.,7.,-9.))
 # Cache the escape before changing the last key of the preceding confirmation.
 # Automatic tangents otherwise pull E51 toward the new C51 wrist position.
 if N==7:
  escape=next(row for row in index if row['id']=='E51')
  restore={}
  for ch in arm('R',1.,1.,1.):
   plug='CTL_'+ch
   restore[plug]=[(t,c.getAttr(plug,time=t)) for t in range(escape['start'],escape['start']+escape['total']+1)]
 # Sample each edited channel before inserting any control keys. The
 # neighbouring portions of a sparse curve must retain their original path.
 for (start,length,p),values in adjustments.items():
  seq=[(start+f-1,c.getAttr(p,time=start+f-1)+values.get(f,0.)) for f in range(1,length+2)]
  for t,v in seq:c.setKeyframe(p,t=t,v=v,itt='auto',ott='auto')
 if N==7:
  for plug,seq in restore.items():
   for t,v in seq:c.setKeyframe(plug,t=t,v=v,itt='auto',ott='auto')
board_accents()
