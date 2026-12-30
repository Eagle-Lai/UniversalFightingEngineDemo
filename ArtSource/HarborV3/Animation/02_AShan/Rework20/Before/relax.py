from skin18 import *
import shutil
if not Path('trial.json').exists():shutil.copyfile('weights18.json','trial.json')
W=json.load(open('trial.json'));old=json.load(open('Before/weights18.json'))
ts=np.concatenate([np.arange(r['start'],r['start']+r['total'])for r in rows])
for k in ['trousers_L','trousers_R']:
 s=part(k);p=v[s];j,q=W[k];q=np.array(q);o=np.array(old[k][1]);idx=np.arange(len(p))
 a,b=[names.index(n+k[-2:])for n in ['hip','knee']]
 bend=Z['data'][ts,b,3];lift=pos[ts,b,1]-pos[ts,a,1]
 frames=np.unique(np.r_[ts[bend.argsort()[::280]],ts[bend.argsort()[-1:-150:-9]],ts[lift.argsort()[-1:-120:-7]],ts[lift.argsort()[::290]]])
 X=np.load('Fix19.npz');bad=np.where(X['metrics'][:,2:4*(len(parts)+8):4].sum(1)>0)[0]
 frames=np.unique(np.r_[frames,bad])
 t=tri[(tri[:,0]>=s.start)&(tri[:,0]<s.stop)]-s.start
 # Preserve original weight support; slide between dominant two
 ix=np.argsort(-o,axis=1)[:,:2];joint=np.array([names.index(n)for n in j])[ix]
 def loc(n):return (mat[frames[:,None],n]@(p-P[n])[None,:,:,None])[...,0]+pos[frames[:,None],n]
 base0=np.zeros((len(frames),len(p),3));R=np.zeros((len(frames),len(p),3,3))
 for name,w in zip(j,o.T):
  n=names.index(name);base0+=((p-P[n])@mat[frames,n].transpose(0,2,1)+pos[frames,n,None])*w[None,:,None];R+=mat[frames,n,None]*w[None,:,None,None]
 delta=loc(joint[:,0])-loc(joint[:,1]);dr=mat[frames[:,None],joint[:,0]]-mat[frames[:,None],joint[:,1]]
 i,h,l=t.T;N=np.cross(p[h]-p[i],p[l]-p[i]);N/=np.sum(N*N,axis=1)[:,None]
 r0=(R[:,i]@N[None,:,:,None])[...,0];rd=(dr[:,i]@N[None,:,:,None])[...,0]
 w=(q-o)[idx,ix[:,0]];allow=(o[idx,ix[:,1]]>1e-6);allow[1176:1388]=False
 e0,e1=np.unique(np.sort(np.vstack([t[:,[0,1]],t[:,[1,2]],t[:,[0,2]]]),1),axis=0).T
 rest=np.linalg.norm(p[e0]-p[e1],axis=1)
 for step in range(55):
  if step<42:
   pts=base0+delta*w[None,:,None];e=pts[:,e0]-pts[:,e1];len0=np.linalg.norm(e,axis=2)
   tt,ee=np.where((len0<rest*.39)|(len0>rest*1.66))
   aa=e0[ee];bb=e1[ee];vec=e[tt,ee]/len0[tt,ee,None]
   g=np.stack([(delta[tt,aa]*vec).sum(1),-(delta[tt,bb]*vec).sum(1)],1)
   ab=np.c_[aa,bb];g*=allow[ab]
   ch=g*((np.clip(len0[tt,ee],rest[ee]*.4,rest[ee]*1.65)-len0[tt,ee])/((g*g).sum(1)+.1))[:,None]
   w+=.63*np.bincount(ab.flatten(),ch.flatten(),len(w))/np.maximum(1,np.bincount(ab.flatten(),minlength=len(w)))
   w=np.clip(w,-.07,np.minimum(o[idx,ix[:,1]],.07))
  pts=base0+delta*w[None,:,None];u=pts[:,h]-pts[:,i];d=pts[:,l]-pts[:,i];n=np.cross(u,d);r=r0+rd*w[i][None,:,None];dot=np.sum(n*r,axis=2)
  if step%15==0:print(k,step,dot.min(),(dot<0).sum(),flush=True)
  a0,b0=np.where(dot<.035)
  if not len(a0):continue
  f=(a0,b0);ii=i[b0];hh=h[b0];ll=l[b0]
  gh=np.cross(d[f],r[f]);gl=np.cross(r[f],u[f])
  g=np.stack([np.sum(n[f]*rd[f]-(gh+gl)*delta[a0,ii],axis=1),np.sum(gh*delta[a0,hh],axis=1),np.sum(gl*delta[a0,ll],axis=1)],1)
  g*=allow[t[b0]];change=g*((.04-dot[f])/(np.sum(g*g,axis=1)+1e-8))[:,None]
  ind=t[b0].flatten();w+=.9*np.bincount(ind,change.flatten(),len(w))/np.maximum(1,np.bincount(ind,minlength=len(w)))
  w=np.clip(w,-.07,np.minimum(o[idx,ix[:,1]],.07))
 o[idx,ix[:,0]]+=w;o[idx,ix[:,1]]-=w;W[k]=[j,o.tolist()]
json.dump(W,open('weights18.json','w'))

