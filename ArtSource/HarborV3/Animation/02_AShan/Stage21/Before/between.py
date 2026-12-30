from pathlib import Path
exec(Path('Before/make18.py').read_text(encoding='utf-8-sig').split('for scene in')[0])
c.file(str(D/'Rig.ma'),o=True,f=True,executeScriptNodes=False)
drivers=json.load(open('drivers.json'))
with open('DriverQA.csv','w',newline='') as f:
 wr=csv.writer(f);wr.writerow(['helper','angle','dy','dz','errorCm'])
 for name,(src,angles,offsets) in drivers.items():
  target='J_'+name
  orig=np.array(c.getAttr(target+'.t')[0])
  for p in c.listConnections('J_'+src+'.rx',s=True,d=False,p=True)or[]:
   if c.isConnected(p,'J_'+src+'.rx'):c.disconnectAttr(p,'J_'+src+'.rx')
  for ang,expected in zip(angles,offsets):
   c.setAttr('J_'+src+'.rx',ang)
   actual=np.array(c.getAttr(target+'.t')[0])[1:]-orig[1:]
   err=max(abs(actual-expected));wr.writerow([name,ang,*actual,err])
   assert err<.001,(name,ang,actual,expected)
print('DRIVERS OK',flush=True)
c.file(str(D/'Motion.ma'),o=True,f=True,executeScriptNodes=False)
qs=[(r['id'],float(r['time'])) for r in csv.DictReader(open('../Hinge16/FingerSub.csv',encoding='utf-8-sig'))];starts={r['id']:r['start']for r in rows}
paths=[om.MSelectionList().add('J_'+n).getDagPath(0)for n in names];poses=np.empty((len(qs),len(paths),4,4))
for i,(key,t) in enumerate(qs):
 c.currentTime(starts[key]+t-1)
 poses[i]=np.array([list(p.inclusiveMatrix()) for p in paths]).reshape(-1,4,4)
assert np.isfinite(poses).all()
print('SUB',len(qs),flush=True)
exec(open('extended.py',encoding='utf-8-sig').read().split('np.savez_compressed')[0].replace('from skin18 import *','pos=poses[:,:,3,:3].copy();mat=poses[:,:,:3,:3].transpose(0,1,3,2).copy()'))
with open('Between.csv','w',encoding='utf-8-sig',newline='')as fil:
 wr=csv.writer(fil);wr.writerow(['id','time','reverse','contacts','floorCm'])
 for (key,t),x in zip(qs,out):wr.writerow([key,t,int(x[2:4*len(keys):4].sum()),int(x[4*len(keys):-1].sum()),x[-1]])
print('CHECK',len(pairs),out[:,2:4*len(keys):4].sum(),out[:,4*len(keys):-1].sum(),out[:,-1].min(),flush=True)
st.uninitialize()
