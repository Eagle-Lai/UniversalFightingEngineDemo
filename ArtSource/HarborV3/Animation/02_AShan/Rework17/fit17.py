from skin import *
old=np.load(D/'Before/sculpt.npy')
W=json.load(open(D/'Before/weights.json'))
norm=lambda x:np.linalg.norm(x,axis=-1)
times=np.concatenate([np.arange(r['start'],r['start']+r['total']) for r in rows])
v[:]=old
for side in ['_L','_R']:
 for arm in [True,False]:
  k=('arm' if arm else 'trousers')+side;s=part(k);p=v[s];j,q=W[k];q=np.array(q)
  a,b,c=[names.index(n+side) for n in (['shoulder','elbow','wrist'] if arm else ['hip','knee','ankle'])]
  axis=P[c]-P[a];axis/=norm(axis)
  lat=np.cross([0.,0.,1.],axis)*(1 if side=='_L' else -1)
  xyz=p-P[b];x=xyz@lat;y=xyz@axis;z=xyz[:,2]
  def g(center,width):return np.exp(-((y-center)/width)**2)
  if arm:
   # Condyles, triceps tendon, olecranon and brachioradialis
   lateral=(.065*g(-.7,2.2)-.063*g(2.5,2.4)+.05*g(6,3.4)-.046*g(-5,3.6)+.032*g(-14,5))*x
   back=np.clip(-z/5,0,1);front=np.clip(z/5,0,1)
   dz=back*(.38*g(-3,2.6)-.27*g(.4,1.8)+.21*g(4,3)) + front*(.36*g(-12,4)-.38*g(-3,3)-.23*g(3,2.7))
  else:
   # Taper cloth below patella, keep seam and ankle attachment fixed
   lateral=x*(.032*g(-2,2.8)-.061*g(3.6,3.1)+.018*g(-10,4))
   dz=np.clip(z/8,0,1)*(.24*g(-1.3,2.9)-.59*g(3.6,3.1)-.3*g(-6,3))+np.clip(-z/6,0,1)*.32*g(0,3.2)
   dz[1176:]=0;lateral[1176:]=0
  p+=lateral[:,None]*lat+dz[:,None]*[0,0,1]
  t=tri[(tri[:,0]>=s.start)&(tri[:,0]<s.stop)]-s.start
  edges=np.unique(np.sort(np.vstack([t[:,[0,1]],t[:,[1,2]],t[:,[0,2]]]),1),axis=0)
  i,h=edges[np.max(abs(y[edges]),axis=1)<(13 if arm else 10)].T
  rest=norm(p[i]-p[h]);ix=np.argsort(-q,axis=1)[:,:2];idx=np.arange(len(p))
  allow=(q[idx,ix[:,1]]>0)&(abs(y)<(10 if arm else 8))
  if not arm:allow[1176:]=False
  joint=np.array([names.index(u) for u in j])[ix]
  angle=norm(pos[times,a]-pos[times,c])
  ts=times[np.argsort(angle)[np.linspace(0,len(times)-1,32).astype(int)]]
  def loc(f):
   n=joint[:,f];return (mat[ts[:,None],n]@(p-P[n])[None,:,:,None])[...,0]+pos[ts[:,None],n]
  base0=loc(1);delta=loc(0)-base0
  w0=q[idx,ix[:,0]];w=w0.copy();m=0;vv=0
  for step in range(81):
   pts=base0+delta*w[None,:,None];e=pts[:,i]-pts[:,h];ratio=norm(e)/rest
   loss=np.log(ratio);dr=e*(loss**3/norm(e)**2)[:,:,None]
   grad=(np.bincount(i,(dr*delta[:,i]).sum((0,2)),len(p))-np.bincount(h,(dr*delta[:,h]).sum((0,2)),len(p)))/len(ts)+.65*(w-w0)
   if step in [0,80]:print(k,step,ratio.min(),ratio.max(),np.mean(loss**4),abs(w-w0).max())
   if step==80:break
   m=.9*m+.1*grad;vv=.98*vv+.02*grad**2
   w=np.clip(w-.004*(1-step/81)*m/(np.sqrt(vv)+1e-9)*allow,np.maximum(0,w0-.055),np.minimum(1,w0+.055))
  q[idx,ix[:,0]]=w;q[idx,ix[:,1]]=1-w;W[k]=[j,q.tolist()]
np.save(D/'sculpt.npy',v);json.dump(W,open(D/'weights.json','w'))
