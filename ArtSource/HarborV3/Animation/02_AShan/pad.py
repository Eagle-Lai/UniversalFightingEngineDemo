from skin import *
z=np.load(D/'BeforePad09.npz')
data=z['data'];pos=z['pos'];mat=z['mat']
# The preceding clip owns end+1. Pre-roll must come from the incoming pose.
for row in rows:
 t=row['start']
 for x in [data,pos,mat]:x[max(0,t-1):t]=x[t]
np.savez(D/'keys.npz',data=data,pos=pos,mat=mat,names=names)

