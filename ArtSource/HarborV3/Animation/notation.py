"""Key scores. Each field is frame, body, left hand, right hand, footwork, optional tool level.
! advances through the designed contact list, $ ends, ~ is the last recovery key.
Pose dictionaries are in centimetres at 204 cm. Uppercase footwork codes lead with left.
A leading hold uses the selected guard, not neutral bind. No time warping of clips.
"""
import re
# sink, forward, spinal flexion, yaw, weight on left, tilt, axial roll
body={
'a':(12,-3,9,16,0,0,9),'b':(17,1,13,-22,2,3,-8),
'c':(32,-8,23,9,-4,6,17),'d':(41,6,33,-21,6,-4,24),
'e':(21,-9,5,33,-6,4,-18),'f':(24,-6,17,-32,4,-6,21),
'g':(13,8,13,31,-3,-4,-14),'h':(14,9,12,-34,4,4,19),
'i':(8,-3,-8,5,1,1,0),'j':(17,13,27,43,-5,-9,33),
'k':(18,12,25,-42,5,8,-28),'l':(29,4,20,30,1,12,22),
'm':(23,11,27,2,0,0,6),'n':(15,-10,-11,-20,-4,-7,32),
'o':(24,-5,8,0,0,2,-27),'p':(11,3,-6,27,1,-6,12),
'q':(10,4,-5,-29,-3,9,-23),'r':(34,11,37,28,-8,-10,28),
's':(16,-14,5,-4,4,2,-7),'t':(38,-11,14,-19,2,11,-33),
'u':(15,-4,-15,17,9,-13,8),'v':(16,-6,-14,-23,-10,14,-21),
'w':(25,7,9,48,8,18,37),'x':(27,5,13,-49,-8,-19,-31),
'y':(10,-4,0,8,0,0,12),'z':(36,4,46,2,0,3,18),
'A':(9,-2,7,9,1,-2,6),'B':(20,0,10,-16,6,-5,2),
'C':(37,-9,24,-4,3,1,-8),'D':(46,-2,34,20,-7,-9,23),
'E':(12,-7,-4,45,-6,-10,38),'F':(13,-4,2,-39,6,9,-34),
'G':(9,7,3,19,-4,-5,18),'H':(9,6,6,-17,5,2,-13),
'I':(6,-1,-11,-9,0,-3,4),'J':(15,14,34,22,-5,6,25),
'K':(15,12,31,-24,6,-8,-22),'L':(25,-3,15,-8,15,22,33),
'M':(31,12,34,-1,0,-1,-12),'N':(26,-11,-15,13,-6,-5,11),
'O':(18,0,4,5,0,0,0),'P':(14,0,-8,35,-13,-16,-32),
'Q':(14,0,-7,-38,14,18,36),'R':(29,3,19,6,-13,-21,-23),
'S':(20,-13,-6,-27,7,7,-32),'T':(43,-10,5,7,2,-5,-15),
'U':(12,-5,-19,24,14,-15,-10),'V':(12,-5,-16,-25,-13,16,12),
'W':(22,10,21,54,2,16,32),'X':(21,9,24,-56,-3,-14,-36),
'Y':(8,1,6,1,1,1,2),'Z':(37,13,48,2,0,0,-22)}
# width, height above shoulder after sink, depth
hand=dict(a=(31,-8,38),b=(24,1,54),c=(33,-20,31),d=(48,-32,14),e=(40,7,26),
 f=(50,13,48),g=(25,-18,52),h=(26,23,43),i=(14,14,49),j=(13,2,79),k=(21,24,72),
 l=(13,-32,74),m=(32,-12,76),n=(50,-21,58),o=(61,3,30),p=(47,26,-3),
 q=(28,46,33),r=(24,-6,16),s=(44,-29,-16),t=(11,-9,62),u=(21,45,59),
 v=(58,15,63),w=(17,-56,63),x=(-6,7,55),y=(55,0,-21),z=(32,-67,43),
 A=(36,-4,44),B=(27,-7,49),C=(52,-5,43),D=(41,-17,18),E=(39,26,34),
 F=(42,37,51),G=(17,-22,37),H=(11,28,54),I=(20,52,8),J=(9,6,94),
 K=(23,33,86),L=(21,-41,87),M=(32,-2,87),N=(53,-30,66),O=(78,6,21),
 P=(65,31,16),Q=(17,64,22),R=(37,-7,6),S=(47,-41,1),T=(12,-13,85),
 U=(25,56,55),V=(62,13,57),W=(38,-56,78),X=(-16,-4,67),Y=(59,16,-12),Z=(39,-71,64))
foot=dict(a=(0,0,-17,0),b=(0,0,19,0),c=(1,12,10,-14),d=(3,6,31,7),
 e=(3,0,33,0),f=(2,18,-22,28),g=(1,19,48,-26),h=(1,45,69,-52),
 i=(1,69,71,-68),j=(1,89,75,-64),k=(3,46,35,8),l=(1,14,79,-30),
 m=(2,29,57,-4),n=(3,73,42,13),o=(35,29,56,-29),p=(2,15,-35,31),
 q=(3,50,-17,44),r=(0,8,-31,3),s=(15,9,63,-13),t=(-9,12,60,-23),
 u=(9,93,38,-32),v=(25,73,59,-52),w=(8,0,-29,0),x=(24,41,-5,28),
 y=(10,32,24,28),z=(4,28,27,-23))
# Guard choices, crouch and air entry are part of each performer's score.
guards={6:['aab','bCC','cgt','tbC','Abgq','BnfK'],9:['bca','fCn','cdb','tAg','HacK','bCoq'],
7:['bar','hCb','cDe','tAe','Befq','HAhK'],8:['gbc','fCa','cbG','tgn','Afgy','HofQ'],
10:['jib','fba','cgi','tba','GbgK','bfeq'],11:['gbb','hAg','cgt','tBg','Afcq','HbhK']}
def choreograph(seq):
 for line in seq.strip().splitlines():
  if not line.strip() or line.startswith('#'):continue
  id,*tokens=line.split();begin(id)
  n=active['total'];at=active['at'];hits=iter(at)
  stance=id.startswith('B') or id=='60'
  air=active['input'].startswith(('跳','空'))
  guard=guards[N][int(stance)+2*active['input'].startswith('蹲')+4*air]
  start=1;last=0
  if not tokens[0].startswith('1:'):tokens.insert(0,'1:'+guard)
  if not tokens[-1].startswith('$'):tokens.append('$'+(guards[N][1-int(stance)] if id in ['59','60'] else guard))
  for token in tokens:
   spec,mark=re.fullmatch(r'(\d+:?|!|\$|~)([A-Za-z]{3,5}\d?)',token).groups()
   if spec=='!':t=next(hits)
   elif spec=='$':t=n+1
   elif spec=='~':t=n-3
   else:t=int(spec.rstrip(':'))
   if not last<t<=n+1:raise ValueError((N,id,t,last,token,n))
   last=t
   gear=int(mark[-1])/9 if mark[-1].isdigit() else int(stance)
   mark=mark.rstrip('0123456789')
   center,left,right=mark[:3]
   lf,rf=('a','b') if N in (6,10,11) else ('b','a')
   for m in mark[3:]:
    if m.isupper():lf=m.lower()
    else:rf=m
   h,z,b,y,x,tilt,roll=body[center]
   if N in (7,8,9):y-=6
   # Height-normalized targets with character-specific shoulder clearance.
   scale=P['pelvis'][1]/103.3
   def wrist(m,g):
    w=np.array(hand[m],float)*scale
    w[0]+=P['shoulder_L'][0]-30*scale
    if N==7 and g==1:w[0]=max(37,w[0]+10);w[2]*=.79
    if N==9 and g==1:w[0]=max(28,w[0]+6);w[1]-=10
    if N==11:w[0]=max(16,w[0]+4)
    if N==10:w[0]+=4
    w[0]*=g
    return w
   def shoe(m,g):
    a,b,c,d=foot[m]
    if N==8 and t in at and m in 'hijv':c=max(c,z+math.sqrt(max(400,90**2-(92-h-b)**2-a*a)))
    return (a*g*scale,b*scale,c*scale,d,g*(18 if m=='a' else 6))
   power=1 if t in at else min(.8,abs(y)/65+abs(b)/95)
   if N==6:gear=(gear*14+roll*.26)*power
   if N==9:disc(t,0,0,0,rel=0)
   pose(t,h*scale,z*scale,b,y,wrist(left,1),wrist(right,-1),x=x*scale,lean=tilt,lf=shoe(lf,1),rf=shoe(rf,-1),gear=gear,force=power,roll=roll*(.32 if N==9 else 1),cl=(-.58 if N in (6,10) else .49)*(1-power*.62))
   tools_at(t,gear,power,roll,y,b)
  if at and next(hits,None)!=None:raise RuntimeError(('missing accent',id))
  tools_finish(id,n,at)

