from pathlib import Path
import sys
exec(Path(__file__).with_name('bake.py').read_text(encoding='utf8').split("if sys.argv[1]=='make'")[0])
sk=json.load(open('skeleton.json'))
for f in ['Skin.fbx','Rig.ma']:
 c.file(new=True,f=True)
 if f.endswith('.ma'): c.file(str(D/f),o=True,f=True,executeScriptNodes=False)
 else:c.file(str(D/f),i=True,type='FBX',prompt=False,ignoreVersion=True)
 for k,(parent,p) in sk.items():
  t=np.array(c.xform('J_'+k,q=True,t=True,ws=True))
  rot=c.xform('J_'+k,q=True,ro=True,ws=True)
  if max(abs(t-p))>.001 or max(map(abs,rot))>.001:print('DRIFT',f,k,np.round(t-p,3),np.round(rot,2))
 offset=0
 for k in sorted(json.load(open('weights.json'))):
  p=np.array(om.MFnMesh(shape(k)).getPoints(om.MSpace.kWorld))[:,:3]
  d=np.linalg.norm(np.load('sculpt.npy')[offset:offset+len(p)]-p,axis=1)
  if d.max()>.001:print('BAD',f,k,d.argmax(),d.max())
  offset+=len(p)
st.uninitialize()
