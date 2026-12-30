from skin18 import *
import ctypes as ct
W=np.zeros((len(v),len(P)))
for j,h,w in influences:W[h,j]=w[:,0]
idx=np.argsort(-W,axis=1)[:,:4];w=np.take_along_axis(W,idx,axis=1)
keys=[];group=np.full(len(tri),-1)
for k in parts:
 mask=(tri[:,0]>=part(k).start)&(tri[:,0]<part(k).stop)
 if k.startswith(('arm_','trousers_')):
  h=108.5 if k.startswith('arm') else 47
  y=v[tri].mean(1)[:,1]
  for suff,cut in [('up',y>h+1),('mid',abs(y-h)<=1),('low',y<h-1)]:
   group[mask&cut]=len(keys);keys.append(k+suff)
 else:group[mask]=len(keys);keys.append(k)
pairs=[('hood_welt','collar_lip'),('glove_L','glove_R'),('lamp_case_R','glove_L'),('pouch','jacket'),('strap_0','strap_1')]
for s in ('_L','_R'):
 pairs+=[(k+s+'up',k+s+'low') for k in ['arm','trousers']]
 pairs+=[(a,b) for a in ['glove'+s,'lamp_case'+s,'arm'+s+'low','cuff'+s] for b in ['hood','face','pouch','jacket','goggle_frame'+s,'trousers_Lup','trousers_Rup']]
 pairs+=[('pouch','trousers'+s+'up'),('hood','arm'+s+'up'),('pull'+s,'jacket'),('shoe_mark'+s,'sock'+s)]
pairs+=[('trousers_Llow','trousers_Rlow'),('sole_L','sole_R')]
for s in ['_L','_R']:
 opp='_L' if s=='_R' else '_R'
 for a in ['arm'+s+'low','glove'+s,'cuff'+s,'lamp_case'+s]:
  pairs.extend((a,b) for b in ['trousers_Llow','trousers_Rlow','pocket','zipper','collar','hood_lining','arm'+opp+'up','arm'+opp+'low','lamp_glass'+opp,'pouch_zip','amber_lens'+s,'goggle_frame'+opp])
 for a in ['sneaker','sole','laces']:
  pairs.extend((a+s,b+opp) for b in ['sock','trousers','sneaker','laces'] if b!='trousers')
 pairs.extend([('arm'+s+'low','armhole'+s),('pouch','trousers'+s+'low'),('arm'+s+'low','shoulder_cap'+s),('trousers'+s+'low','trousers'+opp+'up')])
pairs=list(dict.fromkeys(pairs))
args=[np.ascontiguousarray(a,dtype=d) for a,d in zip([v,P,idx,w,mat,pos,tri,group,[[keys.index(a),keys.index(b)]for a,b in pairs]],'ddidddiii')]
labels=[k+'.'+m for k in keys for m in ['min','max','reverse','area']]+[a+'/'+b for a,b in pairs]+['floor']
out=np.zeros((len(pos),len(labels)))
ct.CDLL(str(D/'check18.dll')).check(len(pos),len(P),len(v),len(tri),len(keys),len(pairs),*[ct.c_void_p(x.ctypes.data) for x in args+[out]])
np.savez_compressed(D/(sys.argv[1]+'.npz'),metrics=out,labels=labels)
with open(D/(sys.argv[1]+'.csv'),'w',encoding='utf-8-sig',newline='') as file:
 writer=csv.writer(file);writer.writerow(['id','name','min','max','reverse','floor','intersections'])
 for r in rows:
  x=out[r['start']:r['start']+r['total']];d=x[:,:len(keys)*4]
  writer.writerow([r['id'],r['name'],d[:,::4].min(),d[:,1::4].max(),d[:,2::4].sum(1).max(),x[:,-1].min(),','.join(labels[j]+'@'+str(x[:,j].argmax()+1) for j in range(len(keys)*4,len(labels)-1) if x[:,j].max())])
print('floor',out[:,-1].min())
for i,k in enumerate(keys):
 if out[:,4*i].min()<.48 or out[:,4*i+1].max()>1.55 or out[:,4*i+2].max():print(k,out[:,4*i].min(),out[:,4*i+1].max(),out[:,4*i+2].max())
for j in range(len(keys)*4,len(labels)-1):
 if out[:,j].max():print(labels[j],(out[:,j]>0).sum(),out[:,j].max())

