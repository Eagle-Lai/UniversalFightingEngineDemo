from skin import *
data=Z['data']
for r in rows:
 if not r['input'].startswith('跳'):continue
 s=r['start'];L=r['total'];q=np.arange(L)/(L-1)
 p=(r['first']-1)/(L-1)
 # Independent air attack preview. Parabola peaks at the designed contact.
 y=(43 if r['stance']=='A' else 36)*(1-((q-p)/np.where(q<p,p,1-p))**2)
 y=np.maximum(0,y);dy=y
 pos[s:s+L,:,1]+=dy[:,None];data[s:s+L,0,1]+=dy
np.savez(D/'keys.npz',names=names,data=data,pos=pos,mat=mat)
