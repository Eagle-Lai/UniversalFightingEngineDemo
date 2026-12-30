from pathlib import Path
exec(Path('Before/make18.py').read_text(encoding='utf-8-sig').split('for scene in')[0])
c.loadPlugin('fbxmaya')
for f in ['Skin.fbx','Motion.fbx']:
 c.file(new=True,f=True);c.currentUnit(time='ntscf')
 c.file(str(D/f),i=True,type='FBX',prompt=False,ignoreVersion=True)
 print('OBS',f,len(c.ls(type='joint')),len(c.ls(type='skinCluster')),c.currentUnit(q=True,time=True),flush=True)
 if f=='Skin.fbx':
  for k in limbs:
   m=om.MFnMesh(meshpath(k));p=np.array(m.getPoints(om.MSpace.kWorld))[:,:3];print('OBS',k,p.shape,np.max(abs(p-v[part(k)])))
 else:
  handles=[om.MFnTransform(om.MSelectionList().add('J_'+k).getDagPath(0)) for k in names]
  paths=[h.getPath() for h in handles]
  with open('FBX197.csv','w',encoding='utf-8-sig',newline='')as ff:
   wr=csv.writer(ff);wr.writerow(['id','frames','maxPositionCm','maxRotationMatrixDelta'])
   for i,r in enumerate(rows):
    mx=0;mr=0
    for t in range(r['start'],r['start']+r['total']):
     c.currentTime(t);m=np.array([list(path.inclusiveMatrix()) for path in paths]).reshape(-1,4,4)
     mx=max(mx,abs(m[:,3,:3]-pos[t]).max());mr=max(mr,abs(m[:,:3,:3].transpose(0,2,1)-mat[t]).max())
    wr.writerow([r['id'],r['total'],mx,mr])
    if i%50==0:print('OBS',i,mx,mr,flush=True)
st.uninitialize()
