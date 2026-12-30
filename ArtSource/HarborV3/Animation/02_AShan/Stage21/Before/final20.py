from skin18 import *
import copy
src=json.load(open('Before/weights18.json'));W=copy.deepcopy(src)
orig=np.load('Before/sculpt18.npy');v[:]=orig
report=list(csv.reader(open('Before/Review197.csv',encoding='utf-8-sig')))[1:]
A=np.load('Before/Final19.npz');labels=A['labels'];arr=A['metrics']
norm=lambda x:np.linalg.norm(x,axis=-1)
for k in ['trousers_R','trousers_L','arm_R','arm_L']:
 arm=k.startswith('arm');s=part(k);p=v[s];j,q=src[k];o=np.array(q);idx=np.arange(len(p))
 a,b,c=[names.index(n+k[-2:])for n in (['shoulder','elbow','wrist'] if arm else ['hip','knee','ankle'])]
 axis=P[c]-P[a];axis/=norm(axis);lat=np.cross([0.,0.,1.],axis)*(1 if k.endswith('L') else -1)
 xyz=p-P[b];x=xyz@lat;y=xyz@axis;z=xyz[:,2]
 def G(h,r):return np.exp(-((y-h)/r)**2)
 if arm:
  # Offset the epicondyles and separate the triceps insertion from the olecranon.
  f=np.clip(z/5,0,1);back=np.clip(-z/5,0,1)
  p+=((.075*G(-1.3+.23*x,1.85)-.043*G(2.9,2.4)-.034*G(-5,3.7)+.028*G(8,4))*x)[:,None]*lat
  p[:,2]+=back**2*(.35*G(-3.5,2.9)-.24*G(.6,2.2)+.24*G(4.5,2.6))+f*(.25*G(-4.5,2.8)+.23*G(2.7,2.3)-.19*G(8,3))
  p[:,1]+=.23*back*G(0,2.5)
 else:
  f=np.clip((z-1)/8,0,1);f[1176:1388]=0
  patella=np.exp(-((x-.25)/4.0)**2)
  p[:,2]+=f*(patella*(.48*G(-.7,2.8)-.36*G(3.2,1.9))-.27*G(-5.5,2.1)+.16*G(5.6,1.9))
  p+=((.052*G(-1.8,2.3)-.05*G(3,2.7))*x*f)[:,None]*lat
 t=tri[(tri[:,0]>=s.start)&(tri[:,0]<s.stop)]-s.start
 e0,e1=np.unique(np.sort(np.vstack([t[:,[0,1]],t[:,[1,2]],t[:,[0,2]]]),1),axis=0).T
 rest=norm(p[e0]-p[e1]);ix=np.argsort(-o,axis=1)[:,:2];joint=np.array([names.index(n)for n in j])[ix]
 w=np.zeros(len(p));allow=o[idx,ix[:,1]]>1e-7
 if not arm:allow[1176:1388]=False
 else:allow&=abs(y)<13
 mi=[n for n,l in enumerate(labels) if l.startswith(k) and l.endswith('.min')]
 frames=[];low=[];high=[]
 for r,rec in zip(rows,report):
  assert r['id']==rec[0];st=r['start'];sl=arr[st:st+r['total']]
  j0=5 if arm else 17
  lo=max(min(float(rec[u]),float(rec[u+6])) for u in [j0,j0+1]);hi=max(float(rec[j0+3]),float(rec[j0+9]))
  for tt in set([sl[:,mi].min(1).argmin(),sl[:,np.array(mi)+1].max(1).argmax(),int(r['total']/2),*([19,20,21,22] if r['id']=='86' else [])]):
   frames.append(st+tt);low.append(min(.945,lo+.012));high.append(hi-(.026 if r["id"]=="86" else .004))
 # Build sparse constraints on the most compressed or extended edges and on folds
 frames=np.array(frames);low=np.array(low);high=np.array(high)
 i,h,l=t.T;N=np.cross(p[h]-p[i],p[l]-p[i]);N/=np.sum(N*N,axis=1)[:,None]
 edge=[];face=[]
 for a0 in range(0,len(frames),32):
  ts=frames[a0:a0+32];base0=np.zeros((len(ts),len(p),3));R=np.zeros((len(ts),len(p),3,3))
  for name,val in zip(j,o.T):
   n=names.index(name);base0+=((p-P[n])@mat[ts,n].transpose(0,2,1)+pos[ts,n,None])*val[None,:,None];R+=mat[ts,n,None]*val[None,:,None,None]
  def loc(n):return (mat[ts[:,None],n]@(p-P[n])[None,:,:,None])[...,0]+pos[ts[:,None],n]
  delta=loc(joint[:,0])-loc(joint[:,1]);dr=mat[ts[:,None],joint[:,0]]-mat[ts[:,None],joint[:,1]]
  e=base0[:,e0]-base0[:,e1];ratio=norm(e)/rest;tt,ee=np.where((ratio<low[a0:a0+len(ts),None]+.075)|(ratio>high[a0:a0+len(ts),None]-.075))
  aa=e0[ee];bb=e1[ee];edge.append([aa,bb,e[tt,ee],delta[tt,aa],delta[tt,bb],rest[ee]*low[a0+tt],rest[ee]*high[a0+tt]])
  u=base0[:,h]-base0[:,i];d=base0[:,l]-base0[:,i];r0=(R[:,i]@N[None,:,:,None])[...,0]
  tt,ee=np.where(np.sum(np.cross(u,d)*r0,axis=2)<.26)
  aa=i[ee];bb=h[ee];cc=l[ee];face.append([aa,bb,cc,u[tt,ee],d[tt,ee],delta[tt,aa],delta[tt,bb],delta[tt,cc],r0[tt,ee],(dr[tt,aa]@N[ee,:,None])[...,0]])
 aa,bb,e,da,db,lo,hi=[np.concatenate(z)for z in zip(*edge)]
 ii,hh,ll,u0,d0,di,dh,dl,r0,rd=[np.concatenate(z)for z in zip(*face)]
 def apply(ids,g,err,rate):
  g*=allow[ids];step=g*(err/((g*g).sum(1)+.0002))[:,None]
  id0=ids.ravel();w[:]+=rate*np.bincount(id0,step.ravel(),len(p))/np.maximum(1,np.bincount(id0,minlength=len(p)))
  w[:]=np.clip(w,-.04,np.minimum(.04,o[idx,ix[:,1]]))
 for step in range(130):
  if step<120:
   diff=e+w[aa,None]*da-w[bb,None]*db;length=norm(diff);bad=(length<lo)|(length>hi)
   vec=diff[bad]/length[bad,None];g=np.c_[(da[bad]*vec).sum(1),-(db[bad]*vec).sum(1)]
   apply(np.c_[aa[bad],bb[bad]],g,np.clip(length,lo,hi)[bad]-length[bad],.66)
  u=u0+dh*w[hh,None]-di*w[ii,None];d=d0+dl*w[ll,None]-di*w[ii,None];r=r0+rd*w[ii,None]
  n=np.cross(u,d);dot=(n*r).sum(1);f=dot<.025;gh=np.cross(d[f],r[f]);gl=np.cross(r[f],u[f])
  g=np.c_[(n[f]*rd[f]-(gh+gl)*di[f]).sum(1),(gh*dh[f]).sum(1),(gl*dl[f]).sum(1)]
  apply(np.c_[ii[f],hh[f],ll[f]],g,.03-dot[f],.88)
 print(k,len(aa),len(ii),bad.sum(),f.sum(),abs(w).max(),flush=True)
 o[idx,ix[:,0]]+=w;o[idx,ix[:,1]]-=w;W[k]=[j,o.tolist()]
# 86, frame 21. Redistribute tension along the left leg.
for index in [814,842]:
 k='trousers_L'
 W[k][1][index]=(.53*np.array(W[k][1][index])+.47*np.array(src[k][1][index])).tolist()
np.save('sculpt18.npy',v);json.dump(W,open('weights18.json','w'))

