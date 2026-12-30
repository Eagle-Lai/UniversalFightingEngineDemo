from shape import *
from scipy.spatial import cKDTree
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
import sys
def selfcheck(V,T,onlyself=True):
 # Segment / triangle test, excluding edge and vertex neighbours. Strict non-coplanar hits only.
 T=T.astype(int)
 ed=np.unique(np.sort(np.c_[T.ravel(),np.roll(T,1,axis=1).ravel()],axis=1),axis=0)
 P=V[ed];F=V[T]
 c=P.mean(1);d=F.mean(1)
 rad=np.linalg.norm(P[:,1]-c,axis=-1)
 lim=np.linalg.norm(F-d[:,None],axis=-1).max(1)
 ids=cKDTree(d).query_ball_point(c,rad+lim.max())
 i=np.repeat(np.arange(len(P)),list(map(len,ids)));j=np.concatenate(ids).astype(int)
 mask=(np.linalg.norm(c[i]-d[j],axis=1)<rad[i]+lim[j])&~(ed[i,:,None]==T[j,None,:]).any((1,2))
 if onlyself:
  groups=connected_components(coo_matrix((np.ones(len(ed)),ed.T),shape=(len(V),len(V))),directed=False)[1]
  mask&=groups[ed[i,0]]==groups[T[j,0]]
 i,j=i[mask],j[mask];o,e=P[i].transpose(1,0,2);p,q,r=F[j].transpose(1,0,2)
 u=q-p;w=r-p;vec=e-o
 dot=lambda a,b:(a*b).sum(1)
 a=np.cross(vec,w);b=np.cross(o-p,u);det=dot(u,a)
 inv=np.divide(1.,det,where=abs(det)>1e-10,out=np.zeros_like(det))
 x=inv*dot(o-p,a);y=inv*dot(vec,b);tt=inv*dot(w,b)
 ok=(tt>1.e-6)&(tt<1-1.e-6)&(x>1.e-6)&(y>1.e-6)&(x+y<1-1.e-6)
 return np.column_stack((ed[i[ok]],T[j[ok]]))
def metrics(q,k,s):
 t=q[part(k+sideKey(s))]
 if k=='arm':
  a=t.reshape(36,24,3);c=a.mean(1)
  shoulder,elbow,wrist=c[[4,19,34]]
  u=unit(elbow-shoulder);f=unit(wrist-elbow)
  lag=np.linalg.norm(np.cross(c[20:34]-elbow,f),axis=1)
  return dict(axisAngleDegrees=float(np.degrees(np.arccos(u@f))),forearmDepthCm=abs(float(elbow[2]-wrist[2])),forearmRingOffsetMaxCm=float(lag.max()),elbow=elbow.tolist(),wrist=wrist.tolist())
 if k=='trousers':
  a=t[:1176].reshape(42,28,3)
  return dict(kneeFrontZ=float(a[8,:,2].max()),kneeWidth=float(np.ptp(a[8,:,0])),widthBelowKnee=float(np.ptp(a[5,:,0])))
 a=t[:128].reshape(16,8,3).mean(1)
 n=unit(q[part('lamp_glass'+sideKey(s))].mean(0)-q[part('lamp_case'+sideKey(s))].mean(0))
 return dict(rootToTipCm=float(np.linalg.norm(a[0]-t[129])),palmwardCm=float((a[0]-a[-1])@n))
def verify(q):
 report={}
 for s in [-1,1]:
  tag=sideKey(s)
  for key in ['arm','shoulder_cap','glove','thumb','index','middle','ringFinger','little','trousers','lamp_case','lamp_glass','cuff']:
   name=key+tag;ix=part(name)
   t=tri[(tri[:,0]>=ix.start)&(tri[:,0]<ix.stop)]-ix.start
   qq=q[ix];o=orig[ix]
   hits=selfcheck(qq,t)
   area=lambda pt:np.linalg.norm(np.cross(pt[t[:,1]]-pt[t[:,0]],pt[t[:,2]]-pt[t[:,0]]),axis=1)/2
   da=np.linalg.norm(qq-o,axis=1)
   before=selfcheck(o,t)
   g=dict(count=len(o),changed=int((da>.001).sum()),maxCm=float(da.max()),selfhits=len(hits),previousHits=len(before),flat=int((area(qq)<1.e-8).sum()),previousFlat=int((area(o)<1.e-8).sum()))
   if key in ('arm','index','middle','ringFinger','little','trousers'):
    g['prior']=metrics(orig,key,s);g['current']=metrics(q,key,s)
   if len(hits) or g['flat'] or len(before):print(name,'self',len(before),'->',len(hits),'flat',g['previousFlat'],'->',g['flat'],hits[:3].tolist())
   report[name]=g
  for kind in ['arm','trousers','index','middle','ringFinger','little']:
   g=report[kind+tag]
   if s==-1:print(kind,[(k,round(h,3),round(g['current'][k],3)) for k,h in g['prior'].items() if type(h)==float])
  fingers=['index','middle','ringFinger','little','thumb'];allskin=[];idx=[]
  for n,k in enumerate(fingers):
   ix=part(k+tag);T=tri[(tri[:,0]>=ix.start)&(tri[:,0]<ix.start+130)]
   allskin.append(q[ix.start:ix.start+130]);idx.append(T-ix.start+n*130)
  h=selfcheck(np.vstack(allskin),np.vstack(idx),False)
  print('digit pairs',tag,len(h))
  cloth=[];skin=[]
  for j,k in enumerate(fingers):
   ix=part(k+tag)
   T=tri[(tri[:,0]>=ix.start)&(tri[:,0]<ix.stop)]-ix.start
   skin.append(q[ix]);cloth.append(T+j*230)
  joins=selfcheck(np.vstack(skin),np.vstack(cloth),False)
  cross=joins[joins[:,0]//230!=joins[:,2]//230]
  report['interDigit'+tag]=len(cross)
  print('including sleeves',len(cross),cross[:2])
  report['digitPairs'+tag]=len(h)
 return report
if __name__=='__main__':
 target=sys.argv[1] if len(sys.argv)>1 else 'design'
 report=verify(np.load(H/(target+'.npy')))
 (H/(target+'.json')).write_text(json.dumps(report,indent=2))

