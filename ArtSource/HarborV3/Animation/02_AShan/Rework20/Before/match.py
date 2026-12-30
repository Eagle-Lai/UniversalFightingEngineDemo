from skin18 import *
U=np.memmap('../../../../../Temp/AShan19Playback.bin',mode='r',dtype='f').reshape(7036,5876,3)
rs=[(k[4:],int(n))for k,_,n in csv.reader(open('Ranges.csv')) if k[4:]in ['arm_L','arm_R','trousers_L','trousers_R']]
rem=[];start=0;ref=v
sel=np.concatenate([np.arange(int(a),int(a)+int(n))for k,a,n in csv.reader(open('Ranges.csv')) if k[4:]in ['arm_L','arm_R','trousers_L','trousers_R']])
rest=np.fromfile('UnityRest.bin','f',count=41651*3).reshape(-1,3)[sel]
for k,n in rs:
 s=part(k);a=ref[s];b0=rest[start:start+n]
 d=np.sum((a[:,None]-b0[None,:])**2,axis=2);r=d.argmin(0);print(k,len(np.unique(r)),len(a),np.sqrt(d.min(0).max()),flush=True)
 rem.extend(s.start+r);start+=n
rem=np.array(rem);np.save('unityMap.npy',rem)
W=np.zeros((len(v),len(P)))
for j,h,w in influences:W[h,j]=w[:,0]
uw=np.fromfile('UnityRest.bin',dtype=[('i','i',4),('w','f',4)],offset=41651*12)[sel]
labs=[names.index(x.strip()[2:])for x in open('bones.txt',encoding='utf-8-sig')]
A=np.zeros_like(W[rem])
for k in range(4):A[np.arange(len(rem)),np.array(labs)[uw['i'][:,k]]]+=uw['w'][:,k]
e=abs(A-W[rem]).max(1);print('weights',np.percentile(e,[50,90,95,99,100]),np.sum(e>.01))
for u in e.argsort()[-3:]:print(u,[(names[i],round(A[u,i],4),round(W[rem[u],i],4))for i in np.where(A[u]+W[rem[u]]>0)[0]])
i=np.argsort(-W[rem],axis=1)[:,:4];w=np.take_along_axis(W[rem],i,axis=1)
ts=np.concatenate([np.arange(r['start'],r['start']+r['total']) for r in rows])
errors=[]
for bs in range(0,len(ts),48):
 t=ts[bs:bs+48];p=np.zeros_like(U[bs:bs+len(t)],dtype=float)
 for n in range(4):
  j=i[:,n];p+=((mat[t[:,None],j]@(v[rem]-P[j])[None,:,:,None])[...,0]+pos[t[:,None],j])*w[None,:,n,None]
 errors.extend(np.linalg.norm(p-U[bs:bs+len(t)],axis=2).max(1)*10)
a=0;print('PEAK',np.max(errors),np.percentile(errors,[50,95,99]),flush=True)
with open('Unity197.csv','w',encoding='utf-8-sig',newline='')as f:
 wr=csv.writer(f);wr.writerow(['编号','帧数','最大偏差毫米','所在帧'])
 for r in rows:
  q=errors[a:a+r['total']];wr.writerow([r['id'],len(q),max(q),np.argmax(q)+1]);a+=len(q)

