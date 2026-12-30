from skin18 import *
import copy
W=copy.deepcopy(weights)
def drive(z,stress):
 p=z['pos'].copy();m=z['mat'];d=z['rows' if stress else 'data'].copy()
 controls={}
 for side in ['_L','_R']:
  for joint,parent,sign in [('elbow','shoulder',-1),('knee','hip',1)]:
   a,b,c=[names.index(x+side) for x in [parent,joint,joint+'Cushion']]
   angle=np.array([0,15,30,45,60,75,90,105,120,135,150])
   # Move the joint envelope toward its outer ridge in the parent basis
   r=np.radians(angle/2)
   amp=(.39 if sign<0 else .28)*np.sin(r)**1.6
   offsets=np.c_[np.sin(r)*-amp,sign*np.cos(r)*amp]
   controls[names[c]]=[names[b],(angle*sign).tolist(),offsets.tolist()]
   delta=np.column_stack([np.zeros(len(d))]+[np.interp(sign*d[:,b,3],angle,ch) for ch in offsets.T])
   d[:,c,:3]+=delta;p[:,c]+=(m[:,a]@delta[:,:,None])[:,:,0]
 if stress:np.savez('StressKeys08.npz',pos=p,mat=m,rows=d,joints=z['joints'])
 else:np.savez('keys.npz',pos=p,mat=m,data=d,names=names)
 json.dump(controls,open('drivers.json','w'))
 return p
pos=drive(np.load('Before/keys.npz'),False);drive(np.load('Before/StressKeys08.npz'),True)
orig=np.load('Before/sculpt18.npy')
v[:]=orig
times=np.concatenate([np.arange(r['start'],r['start']+r['total'])for r in rows])
norm=lambda x:np.linalg.norm(x,axis=-1)
for side in ['_L','_R']:
 for arm in [True,False]:
  k=('arm' if arm else 'trousers')+side;s=part(k);p=v[s];j,q=W[k];q=np.array(q)
  a,b,c=[names.index(n+side) for n in (['shoulder','elbow','wrist'] if arm else ['hip','knee','ankle'])]
  lateral=1 if side=='_L' else -1
  axis=P[c]-P[a];axis/=norm(axis);lat=np.cross([0.,0.,1.],axis)*lateral
  xyz=p-P[b];x=xyz@lat;y=xyz@axis;z=xyz[:,2]
  def G(h,r):return np.exp(-((y-h)/r)**2)
  if arm:
   # Ease the abrupt forearm belly and retain paired landmarks above the hinge
   f=np.clip(z/5,0,1);back=np.clip(-z/5,0,1)
   p+=((.027*G(-1.4,2.5)-.047*G(7.4,3.1)+.025*G(3,2.9)-.022*G(-7,3))*x)[:,None]*lat
   p[:,2]+=f*(.37*G(2.7,4)-.53*G(8,3.9)+.38*G(-4,3.7)) + back*(.32*G(-3.6,2.7)-.12*G(.5,1.8)+.24*G(5,3.8))
  else:
   f=np.clip(z/8,0,1);f[1176:1388]=0
   p[:,2]+=f**2*(-.42*G(-1.5,3)+.32*G(3.5,3.5)-.24*G(-7,2.9))
   p+=((.028*G(-1.5,3.1)-.03*G(4,3))*x*f)[:,None]*lat
  t=tri[(tri[:,0]>=s.start)&(tri[:,0]<s.stop)]-s.start
  edges=np.unique(np.sort(np.vstack([t[:,[0,1]],t[:,[1,2]],t[:,[0,2]]]),1),axis=0)
  i,h=edges.T;rest=norm(p[i]-p[h])
  ix=np.argsort(-q,axis=1)[:,:2];idx=np.arange(len(p))
  allow=(q[idx,ix[:,1]]>1e-5)&((abs(y)<12) if arm else ((abs(y)<11)|(y<-25)))
  if not arm:allow[1176:1388]=False
  angle=norm(pos[times,a]-pos[times,c])
  ts=times[np.argsort(angle)[np.linspace(0,len(times)-1,22).astype(int)]]
  if not arm:
   lift=pos[times,b,1]-pos[times,a,1];ts=np.r_[ts,times[np.argsort(lift)[-1:-400:-30]]]
  def loc(n):return (mat[ts[:,None],n]@(p-P[n])[None,:,:,None])[...,0]+pos[ts[:,None],n]
  base0=np.zeros((len(ts),len(p),3))
  for name,w in zip(j,q.T):
   n=names.index(name);base0+=((p-P[n])@mat[ts,n].transpose(0,2,1)+pos[ts,n,None])*w[None,:,None]
  joint=np.array([names.index(u)for u in j])[ix];delta=loc(joint[:,0])-loc(joint[:,1])
  w=np.zeros(len(p));m=0;vv=0
  for step in range(100):
   pts=base0+delta*w[None,:,None];e=pts[:,i]-pts[:,h];ratio=norm(e)/rest
   loss=np.log(ratio);dr=e*((loss**3*np.where(loss>0,3.,.8)+8*np.maximum(0,loss-.38)**2-5*np.maximum(0,-loss-.75)**2)/norm(e)**2)[:,:,None]
   grad=(np.bincount(i,(dr*delta[:,i]).sum((0,2)),len(p))-np.bincount(h,(dr*delta[:,h]).sum((0,2)),len(p)))/len(ts)+1.2*w
   if step in [0,99]:print(k,step,ratio.min(),ratio.max(),np.mean(loss**4),abs(w).max(),flush=True)
   m=.9*m+.1*grad;vv=.98*vv+.02*grad**2
   w=np.clip(w-.003*(1-step/100)*m/(np.sqrt(vv)+1e-9)*allow,-.045,np.minimum(q[idx,ix[:,1]],.045))
  q[idx,ix[:,0]]+=w;q[idx,ix[:,1]]-=w;W[k]=[j,q.tolist()]
np.save('sculpt18.npy',v);json.dump(W,open('weights18.json','w'))
