from skin import *
from scipy.spatial.transform import Rotation as R
import ctypes as ct
exec((D/'extended.py').read_text().split('out=np.zeros')[0])
pairs=[]
for s,t in [('_L','_R'),('_R','_L')]:
 for k in ('index','little','middle','thumb','ringFinger'):
  for b0 in ['hood','face','jacket','pouch','pocket','collar','hood_lining','zipper','pouch_zip','goggle_frame_L','goggle_frame_R','arm'+t+'up','arm'+t+'mid','arm'+t+'low','glove'+t,'cuff'+t,'lamp_case'+t,'trousers_Lup','trousers_Rup','trousers_Llow','trousers_Rlow']:
   pairs.append((k+s,b0))
 for a0 in ('arm'+s+'mid','arm'+s+'low'):
  for b0 in ['strap_0','strap_1','hood_welt','collar_lip','pull_L','pull_R','zip_edge_L','zip_edge_R','armhole'+t,'lamp_case'+t,'cuff'+t,'arm'+t+'mid']:
   pairs.append((a0,b0))

pairs=list(dict.fromkeys(pairs))
args[-1]=np.ascontiguousarray([[keys.index(a),keys.index(b)]for a,b in pairs],dtype='i')
labels=[k+'.'+m for k in keys for m in ['min','max','reverse','area']]+[a+'/'+b for a,b in pairs]+['floor']
skeleton=json.load(open(D/'skeleton.json'))
data=Z['data']
lib=ct.CDLL(str(D/'check.dll'))
probes=[]
for r in rows:
 count=8 if r['id'] in ['A07','A08','AS00','BS00','40','88','36','51','59','60','A18','BX2','AS04','B06','61','B08','S03'] else 2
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
with open(D/'FingerSub.csv','w',encoding='utf-8-sig',newline='') as file:
 writer=csv.writer(file);writer.writerow(['id','time','reverse','floor','intersections']);writer.writerows(result)
bad=[x for x in result if x[2] or x[4]]
print('samples',len(result),len(bad),'floor',min(x[3] for x in result),bad[:5])
