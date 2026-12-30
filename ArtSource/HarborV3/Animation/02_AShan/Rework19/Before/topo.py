from skin import *
import maya.standalone as st
st.initialize()
import maya.cmds as c,maya.api.OpenMaya as om
c.file(str(D/'Before/02_AShan.ma'),o=True,f=True,executeScriptNodes=False)
new=[];newtri=[];newuv=[];bounds=[0];W=json.load(open('Before/weights.json'))
uv0=mesh['uv'].reshape(-1,3,2)
for k in parts:
 s=part(k);p=np.load('Before/sculpt.npy')[s].copy()
 if k not in ['arm_L','arm_R','trousers_L','trousers_R']:
  cut=(tri[:,0]>=s.start)&(tri[:,0]<s.stop);t=tri[cut]-s.start;u=uv0[cut]
 else:
  arm=k.startswith('arm');n=24 if arm else 28
  lo,hi=(14,24) if arm else (4,14)
  j,w=W[k];w=np.array(w);z=np.load(k+'.npz')
  counts,idx,ui,uv=[z[a] for a in ['faces','idx','ui','uv']]
  # Split the longitudinal edges, retaining one shared vertex and separate UV seams.
  first=lo*n;end=hi*n;ids=np.arange(first,end)
  B=len(p);p=np.vstack([p,(p[ids]+p[ids+n])*.5]);w=np.vstack([w,(w[ids]+w[ids+n])*.5])
  a=lo*(n+1);b0=hi*(n+1);U=len(uv)
  uv=np.vstack([uv,(uv[a:b0]+uv[a+n+1:b0+n+1])*.5])
  def split(arr,start,offset):
   q=arr[4*first:4*end].reshape(-1,4);mid=q[:,:2]-start+offset
   return np.r_[arr[:4*first],np.c_[q[:,:2],mid[:,::-1],mid,q[:,2:]].flatten(),arr[4*end:]]
  idx=split(idx,first,B);ui=split(ui,a,U);counts=np.r_[counts[:first],np.full(2*len(ids),4),counts[end:]]
  # Shape transverse landmarks with profiles in the local ring coordinates
  I=np.r_[np.arange(B)//n,ids//n+.5];ang=np.r_[np.arange(B)%n,ids%n]*2*np.pi/n
  lateral=-np.sin(ang)*(1 if k.endswith('L') else -1)*(1 if arm else -1)
  f=np.maximum(0,np.cos(ang));back=np.maximum(0,-np.cos(ang));sign=1 if k.endswith('L') else -1
  def G(h,r):return np.exp(-((I-h)/r)**2)*np.clip(np.minimum(I-lo,hi-I),0,1)
  if arm:
   # Offset medial and lateral epicondyles, olecranon and forearm muscle belly
   p[:,0]+=sign*lateral*(.36*G(18.5+.45*lateral,1.1)-.44*G(20.45,1.3)+.29*G(22.6,1.5)-.22*G(16.5,1.3))
   p[:,2]+=back**2*(.44*G(17.4,1.4)+.31*G(20.3,1.4)-.16*G(19.1,1.1))+f**2*(.31*G(19,1.2)-.43*G(20.9,1.2)-.21*G(17,1))
   p[:,1]+=.38*back**2*G(19,1.5)-.23*lateral*G(18.6,1.1)
  else:
   # Front cloth over patella and tibial tuberosity; isolate compressed rear seam
   p[:,2]+=f**3*(-.47*G(8.65,1.65)+.23*G(6.1,1.3)-.28*G(11.5,1.3))
   p[:,0]+=sign*lateral*f*(.44*G(8.7,1.8)-.31*G(6.2,1.1))
   p[:,1]+=.09*f**2*G(7.5,1.5)
  # Fair the fold with two passes along the newly inserted flow
  grid=np.c_[ids.reshape(-1,n),np.arange(B,len(p)).reshape(-1,n)].reshape(-1,n)
  grid=np.vstack((grid,np.arange(end,end+n)))
  for _ in range(6):
   m=grid[1:-1];mix=(.44 if arm else .22*f[m])[...,None] if not arm else .51
   p[m]+=mix*((p[grid[:-2]]+p[grid[2:]])*.5-p[m])
   w[m]+=mix*((w[grid[:-2]]+w[grid[2:]])*.5-w[m])
  if arm:
   for loop in range(3):
    r=grid[1:-1]
    mask=np.clip((I[r]-14)/2,0,1)*np.clip((24-I[r])/2,0,1)
    for arr in [p,w]:
     arr[r]+=.28*mask[:,:,None]*((np.roll(arr[r],1,1)+np.roll(arr[r],-1,1))*.5-arr[r])
  np.put_along_axis(w,np.argsort(-w,axis=1)[:,4:],0,axis=1);w[w<1e-7]=0;w/=w.sum(1)[:,None]
  assert (w>0).sum(1).max()<=4
  W[k]=[j,w.tolist()]
  obj='C02_'+k;m=om.MFnMesh(om.MSelectionList().add(c.listRelatives(obj,s=True,ni=True,f=True)[0]).getDagPath(0))
  for ii in c.getAttr(m.name()+'.pnts',multiIndices=True) or []:c.setAttr(m.name()+'.pnts[%d]'%ii,0,0,0,type='float3')
  m.createInPlace(om.MPointArray(p.tolist()),counts.tolist(),idx.tolist())
  m.clearUVs();m.setUVs(*uv.T.tolist());m.assignUVs(counts.tolist(),ui.tolist());m.updateSurface()
  offs,verts=m.getTriangleOffsets();t=np.array(m.getTriangles()[1]).reshape(-1,3);u=uv[ui[np.array(verts)]].reshape(-1,3,2)
  assert np.array_equal(idx[np.array(verts)],t.flatten())
  print('TOPO',k,m.numVertices,m.numPolygons,m.numUVs(),(w>0).sum(1).max(),len(c.polyInfo(obj,nmv=True,nme=True,lf=True) or []),flush=True)
  np.savez(k+'18.npz',counts=counts,idx=idx,ui=ui,uv=uv)
 new.append(p);newtri.append(t+bounds[-1]);newuv.append(u);bounds.append(bounds[-1]+len(p))
np.savez('mesh18.npz',tri=np.vstack(newtri),uv=np.vstack(newuv),bounds=bounds)
np.save('sculpt18.npy',np.vstack(new));json.dump(W,open('weights18.json','w'))
c.file(rename=str(D/'02_AShan.ma'));c.file(save=True,type='mayaAscii',force=True)
st.uninitialize()



