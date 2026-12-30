from skin import *
from scipy.spatial.transform import Rotation as R
import ctypes as ct
exec((D/'extended.py').read_text().split('out=np.zeros')[0])
skeleton=json.load(open(base/'skeleton.json'))
data=Z['data']
lib=ct.CDLL(str(D/'check.dll'))
probes=[]
for r in rows:
 count=8 if r['id'] in ['AS00','BS00','40','88','36','51','59','60','A18','BX2','AS04','B06','61','B08','S03'] else 2
 probes.extend((r['id'],t+1+s/count,r['start']+t,s/count) for t in range(r['total']-1) for s in range(1,count))
result=[]
for start in range(0,len(probes),900):
 seg=probes[start:start+900];f=np.array([q[2] for q in seg]);alpha=np.array([q[3] for q in seg])[:,None,None]
 z=data[f]*(1-alpha)+data[f+1]*alpha
 p=z[:,:,:3].copy();m=R.from_euler('xyz',z[:,:,3:].reshape(-1,3),degrees=True).as_matrix().reshape(len(seg),len(names),3,3)
 for i,k in enumerate(names[1:],1):
  j=names.index(skeleton[k][0]);assert j<i
  p[:,i]=np.einsum('nij,nj->ni',m[:,j],p[:,i])+p[:,j]
  m[:,i]=m[:,j]@m[:,i]
 aa=args.copy();aa[4]=np.ascontiguousarray(m);aa[5]=np.ascontiguousarray(p)
 o=np.zeros((len(p),len(labels)))
 lib.check(len(p),len(P),len(v),len(tri),len(keys),len(pairs),*[ct.c_void_p(x.ctypes.data) for x in aa+[o]])
 for row,vv in zip(seg,o):
  result.append([row[0],row[1],vv[2:4*len(keys):4].sum(),vv[-1],','.join(labels[h] for h in range(4*len(keys),len(labels)-1) if vv[h]>0)])
with open(D/'Subframes.csv','w',encoding='utf-8-sig',newline='') as file:
 writer=csv.writer(file);writer.writerow(['id','time','reverse','floor','intersections']);writer.writerows(result)
bad=[x for x in result if x[2] or x[4]]
print('samples',len(result),len(bad),'floor',min(x[3] for x in result),bad[:5])
