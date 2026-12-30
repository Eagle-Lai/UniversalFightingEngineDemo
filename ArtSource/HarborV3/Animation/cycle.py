# Preserve the exact pose at the wrap. Match incoming/outgoing control
# velocity in unwrapped local space, rejoin each authored arc over 3 samples.
def periodic():
 for r in index:
  if r['id'] not in ['AS00','AS01','BS00','BS01','AS02','BS02','AS03','BS03','S20','S21']:continue
  a=r['start'];b=a+r['total']
  for plug in list(keys):
   if not c.keyframe(plug,q=1,kc=1):continue
   seq=[c.getAttr(plug,time=t) for t in (b-3,b-2,b-1,b,a,a+1,a+2,a+3)]
   if np.ptp(seq)<1.e-6:continue
   x=np.array(seq,float)
   if plug[-3:] in ('.rx','.ry','.rz'):x=np.degrees(np.unwrap(np.radians(x)))
   if abs(x[3]-x[4])>1.e-4:continue
   slope=(x[6]-x[1])*.12
   if plug.endswith(('.Press','.Open','.Exchange','.Release')):slope=0
   for edge,direction,base,q in [(a,1,seq[4],x[6]-x[4]),(b,-1,seq[3],x[1]-x[3])]:
    c.setKeyframe(plug,t=edge+direction,v=base+slope*direction,itt='auto',ott='auto')
    c.setKeyframe(plug,t=edge+direction*2,v=base+q*.76+.48*slope*direction,itt='auto',ott='auto')
    c.keyTangent(plug,t=(edge,edge),itt='linear',ott='linear')
periodic()

# Keep the release independent of the preceding throw's last support key.
# Preserve the outgoing wrist tangent in the authored E51 escape.
if N==7 and not pair:
 escape=next(row['start'] for row in index if row['id']=='E51')
 c.keyTangent('CTL_IK_Arm_R.ry',time=(escape,escape),edit=True,lock=False)
 c.keyTangent('CTL_IK_Arm_R.ry',time=(escape,escape),edit=True,outTangentType='fixed',outAngle=-86.63220794447838)
