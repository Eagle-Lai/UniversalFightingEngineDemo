# Override the socket weights with two non-coplanar tosses. Keep wrist bands attached.
r=next(k for k in index if k['id']=='41')
for sign,name in [(1,'red_drum_R'),(-1,'blue_drum_L')]:
 ctrl='CTL_'+name
 for attr in ['tx','ty','tz','Exchange']:c.cutKey(ctrl,at=attr,t=(r['start'],r['start']+30),clear=True)
 for i in range(1,32):
  t=r['start']+i-1
  w=np.clip((i-8)/6,0,1)-np.clip((i-18)/6,0,1)
  c.setKeyframe(ctrl,at='Exchange',t=t,v=w,itt='linear',ott='linear')
  c.currentTime(t)
  phase=math.sin(math.pi*w)
  world=np.array([0,sign*23+(13 if sign<0 else 0),33+(8 if sign<0 else 0)])*phase
  off=world@mat('Zero_'+name)[:3,:3].T
  for ch,v in zip('xyz',off):c.setKeyframe(ctrl,at='t'+ch,t=t,v=v,itt='linear',ott='linear')

