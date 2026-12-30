from skin import *
weights=json.load(open(D/'StartWeights.json'))
for s in ['_R','_L']:
 k='arm'+s;a,e,b=[P[names.index(n+s)] for n in ['shoulder','elbow','wrist']]
 d=(b-e)/np.linalg.norm(b-e);local=v[part(k)]-e;h=local@d;front=np.clip(local[:,2]/5.,-1,1)
 span=10.6+.15*front
 u=np.clip(abs(h)/span,0,1)
 # Keep long bones rigid outside the elbow. Smooth out the terminal derivative.
 u=u+.90*u*u*(1-u)
 profile=np.where(h<0,1-u,1+u)
 profile=np.where(h>12,2+np.interp(h,[12,20.5,23.5,26.9],[0,1,1.2,2]),profile)
 w=np.maximum(0,1-abs(profile[:,None]-np.arange(5)))
 weights[k]=[weights[k][0],w.tolist()]
 # Pull the distal trouser opening toward the tibia so it cannot bow over the sock.
 k='trousers'+s;js,w=weights[k];w=np.asarray(w)
 q=np.clip((47.01-v[part(k),1])/12,0,1)
 ratio=1-(.85*q*q*(1-q))
 f=np.where(v[part(k),1]<47.01,w[:,1]*(1-ratio),0)
 w[:,0]+=f;w[:,1]-=f
 weights[k]=[js,w.tolist()]
json.dump(weights,open(D/'weights.json','w'))
