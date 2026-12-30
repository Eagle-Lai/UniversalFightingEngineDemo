import sys,os

from elbow import *
v=np.load(H/'Readma.npy')
for s in [-1,1]:
 sl=part('arm'+sideKey(s))
 ta=tri[(tri[:,0]>=sl.start)&(tri[:,0]<sl.stop)]
 ta=ta[((ta>=sl.start+11*24)&(ta<sl.start+30*24)).any(1)]
 rest=tri[(tri[:,0]<sl.start)|(tri[:,0]>=sl.stop)]
 old=None
 for q in [orig,v]:
  X=q[ta].reshape(-1,3)
  near=rest[((q[rest].max(1)>=X.min(0))&(q[rest].min(1)<=X.max(0))).all(1)]
  hits=selfcheck(q,np.vstack([ta,near]),False)
  subset=hits[((hits[:,0]>=sl.start)&(hits[:,0]<sl.stop))!=((hits[:,2]>=sl.start)&(hits[:,2]<sl.stop))]
  arms=subset[(subset>=sl.start)&(subset<sl.stop)]
  other=subset[(subset<sl.start)|(subset>=sl.stop)]
  print(s,len(subset),'rings',np.unique((arms-sl.start)//24),'parts',{shape.parts[k] for k in np.searchsorted(shape.b,other,side='right')-1})
  if old is not None:assert set(map(tuple,subset))==old
  old=set(map(tuple,subset))

