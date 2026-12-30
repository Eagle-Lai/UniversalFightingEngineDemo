from skin import *
exec((D/'extended.py').read_text().split('out=np.zeros')[0])
legacy=pairs.copy()
pairs=[]
for s,t in [('_L','_R'),('_R','_L')]:
 for k in ('index','little','middle','thumb','ringFinger'):
  for b0 in ['hood','face','jacket','pouch','pocket','collar','hood_lining','zipper','pouch_zip','goggle_frame_L','goggle_frame_R','arm'+t+'up','arm'+t+'mid','arm'+t+'low','glove'+t,'cuff'+t,'lamp_case'+t,'trousers_Lup','trousers_Rup','trousers_Llow','trousers_Rlow']:
   pairs.append((k+s,b0))
 for a0 in ('arm'+s+'mid','arm'+s+'low'):
  for b0 in ['strap_0','strap_1','hood_welt','collar_lip','pull_L','pull_R','zip_edge_L','zip_edge_R','armhole'+t,'lamp_case'+t,'cuff'+t,'arm'+t+'mid']:
   pairs.append((a0,b0))

pairs=list(dict.fromkeys(pairs))
pairs=list(dict.fromkeys(legacy+pairs))
args[-1]=np.ascontiguousarray([[keys.index(a),keys.index(b)] for a,b in pairs],dtype='i')
labels=[k+'.'+m for k in keys for m in ['min','max','reverse','area']]+[a+'/'+b for a,b in pairs]+['floor']
if '--stress' in sys.argv:
 z=np.load(D/'StressKeys08.npz')
 qs=[('stress',i+1) for i in range(121)]
 target='StressProbes.csv'
else:
 z=np.load(D/'SubPose14.npz')
 qs=[(r['id'],r['time'])for r in csv.DictReader(open(D/'FingerSub.csv',encoding='utf-8-sig'))]
 target='MayaSubframes.csv'
mat=z['mat'];pos=z['pos'];args[4]=np.ascontiguousarray(mat,dtype='d');args[1]=np.ascontiguousarray(np.load(D/'rev.npy'),dtype='i')
args[5]=np.memmap(D.parents[4]/'Temp/AShanRebuild15Between.bin',dtype='f',mode='r').reshape(len(qs),40571,3)
target='UnityBetween.csv'
out=np.zeros((len(pos),len(labels)))
ct.CDLL(str(D/'unitycheck.dll')).check(len(pos),len(P),len(v),len(tri),len(keys),len(pairs),*[ct.c_void_p(x.ctypes.data) for x in args+[out]])
with open(D/target,'w',newline='',encoding='utf-8-sig') as f:
 wri=csv.writer(f);wri.writerow(['id','time','reverse','floor','intersections'])
 for (k,t),s in zip(qs,out):
  wri.writerow([k,t,int(s[2:len(keys)*4:4].sum()),s[-1],','.join(labels[h] for h in np.where(s[len(keys)*4:-1]>0)[0]+len(keys)*4)])
print(target,len(pairs),len(qs),'floor',out[:,-1].min(),'flip',out[:,2:len(keys)*4:4].sum(),'hits',out[:,len(keys)*4:-1].sum())
