from pathlib import Path
import sys
exec(Path(__file__).with_name('bake.py').read_text(encoding='utf8').split("if sys.argv[1]=='make'")[0])
target=np.load('Stress08.npz');out={}
for f in ['Skin.fbx','Stress08.fbx']:
 c.file(new=True,f=True);c.currentUnit(t='ntscf')
 c.file(str(D/f),i=True,type='FBX',prompt=False,ignoreVersion=True)
 fns=[om.MFnMesh(shape(k)) for k in target['names'].tolist()]
 diff=[]
 for t in range(1 if f=='Skin.fbx' else 121):
  c.currentTime(t+1)
  p=np.concatenate([np.array(fn.getPoints(om.MSpace.kWorld))[:,:3] for fn in fns])
  ref=np.load('sculpt.npy') if f=='Skin.fbx' else target['points'][t]
  diff.append(float(np.linalg.norm(p-ref,axis=1).max()))
 out[f]=diff;print(f,len(c.ls(type='joint')),max(diff),flush=True)
json.dump(out,open('SurfaceReadback.json','w'))
st.uninitialize()
