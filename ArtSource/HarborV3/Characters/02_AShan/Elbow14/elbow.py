from pathlib import Path
import sys,os,hashlib,json
import numpy as np
H=Path(__file__).resolve().parent;C=H.parent;A=C/'Anatomy12'
os.environ['AS12']=str(A)
sys.path.insert(0,str(A))
import shape
from shape import part,tri,basis,sideKey,stations
from check import selfcheck
prior=C/'Elbow13'
orig=np.load(prior/'Readma.npy')
def checksource():
 for ext in ['ma','fbx']:
  path=prior/('02_AShan_Elbow13.'+ext)
  assert hashlib.sha256(path.read_bytes()).hexdigest()==json.load(open(prior/'validation.json'))[ext.upper()]['sha256']
def edit():
 checksource()
 v=orig.copy()
 # Axial coordinates fixed. Differential growth of the two transverse radii,
 # blending into the biceps / triceps tendons and proximal forearm.
 rows=np.arange(14,30)
 depth=np.array([0,0,0,.34,.93,1.35,1.53,1.56,1.65,1.68,1.76,1.87,1.82,1.62,1.38,.99,.61,.26,.06])
 width=np.array([0,0,0,.38,.98,1.37,1.41,1.28,1.25,1.39,1.48,1.56,1.5,1.36,1.22,.96,.58,.24,.055])
 for s in [-1,1]:
  o,u,x,z=basis(s)
  q=v[part('arm'+sideKey(s))].reshape(36,24,3)
  for j in rows:
   p=q[j];a=p-p.mean(0);r=a@x;f=a@z
   # Preserve the fossa and ulna. A little more support on the brachioradialis side.
   dz=f*depth[j-11]/np.ptp(f)
   dx=r*width[j-11]/np.ptp(r)
   lateral=r/np.ptp(r);anterior=f/np.ptp(f)
   dz*=1+.17*anterior+.094*lateral
   dx*=1+.14*anterior-.05*lateral
   # Soften just the front transition in the distal biceps tendon and blend into the proximal flexor.
   dz+=.068*np.exp(-((j-18.36)/1.66)**2)*np.maximum(anterior*2,0)**2
   # Shape the lateral ridge, keeping the underside of the elbow distinct.
   ridge=np.exp(-((j-21.2)/3.4)**2)*np.maximum(2*lateral,0)**2
   dx+=.13*ridge*(.55+anterior)
   dz+=.16*ridge
   shift=dz[:,None]*z+dx[:,None]*x
   p+=shift-shift.mean(0)
 np.save(H/'design.npy',v)
def check(v):
 report={}
 mask=np.ones(len(orig),dtype=bool)
 for s in [-1,1]:
  o,u,x,z=basis(s);key='arm'+sideKey(s);sl=part(key)
  mask[sl.start+14*24:sl.start+30*24]=False
  old=orig[sl].reshape(36,24,3);new=v[sl].reshape(36,24,3)
  T=tri[(tri[:,0]>=sl.start)&(tri[:,0]<sl.stop)]-sl.start
  def normals(pts):
   a,b,c=pts.reshape(-1,3)[T].transpose(1,0,2)
   return np.cross(b-a,c-a)
  n0=normals(old);n=normals(new)
  assert ((n0*n).sum(1)>0).all()
  assert np.linalg.norm(n,axis=1).min()>.0001
  assert not len(selfcheck(new.reshape(-1,3),T))
  drift=np.linalg.norm(old.mean(1)-new.mean(1),axis=1).max()
  assert drift<.0001
  def dims(q):
   return np.c_[np.ptp(q@x,axis=1),np.ptp(q@z,axis=1)]
  report[key]=dict(ringsOld=dims(old).tolist(),ringsNew=dims(new).tolist(),centerErrorCm=float(drift),vertices=int((np.linalg.norm(new-old,axis=-1)>.001).sum()),flips=0,selfIntersections=0)
  print(key,np.c_[dims(old)[19],dims(new)[19]],'centres',drift)
 assert np.max(abs(v[mask]-orig[mask]))<.0001
 report['unrelatedMaxCm']=float(np.max(abs(v[mask]-orig[mask])))
 return report
if __name__=='__main__':
 if len(sys.argv)==1:edit()
 name=sys.argv[1] if len(sys.argv)>1 else 'design'
 report=check(np.load(H/(name+'.npy')))
 (H/(name+'.json')).write_text(json.dumps(report,indent=2))

