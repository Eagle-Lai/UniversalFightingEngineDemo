from skin import *
rev=np.load(D/'rev.npy')
regions=['arm_L','arm_R','trousers_L','trousers_R','glove_L','glove_R','lamp_case_L','lamp_case_R']
inc=np.zeros(len(v),bool)
for k in regions:inc[part(k)]=True
ix=np.where(inc)[0]
filtered=[(j,np.searchsorted(ix,h[inc[h]]),v[h[inc[h]]]-P[j],w[inc[h]]) for j,h,w in influences if inc[h].any()]
order=rev[ix]
sub=[np.where((ix>=part(k).start)&(ix<part(k).stop))[0] for k in regions]
log=[]
for file in sorted((D/'JointPlay').glob('play*.csv')):
 n=int(file.stem[4:]);pts=np.memmap(D.parents[4]/('Temp/AShanRebuild15Full%d.bin'%n),dtype='f',mode='r').reshape(-1,40571,3)
 cursor=0
 for j,row in enumerate(csv.reader(open(file,encoding='utf-8-sig'))):
  r=rows[n+j];assert r['id']==row[0];f=r['start'];h=r['total']
  q=np.zeros((h,len(ix),3))
  for bone,a,u,w in filtered:q[:,a]+=((u@mat[f:f+h,bone].transpose(0,2,1))+pos[f:f+h,bone,None])*w
  err=np.linalg.norm(q-pts[cursor:cursor+h,order]*[-100,100,100],axis=2)
  for t in range(h):log.append([r['id'],t+1]+[round(float(err[t,b].max()),7) for b in sub])
  cursor+=h
 assert cursor==len(pts)
log.sort(key=lambda x:(x[0],x[1]))
with open(D/'LimbSurface.csv','w',newline='',encoding='utf-8-sig') as f:
 out=csv.writer(f);out.writerow(['id','frame']+regions);out.writerows(log)
print(len(log),np.array([x[2:]for x in log]).max(0))
