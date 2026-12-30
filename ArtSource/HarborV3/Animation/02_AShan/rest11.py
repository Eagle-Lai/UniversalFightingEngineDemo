from pathlib import Path
import sys
root=Path(__file__).resolve().parent;H=root/'Anatomy11'
code=(root/'bake.py').read_text(encoding='utf-8-sig')
code=code.split(" c.file(str(base/'Rig.ma')")[0].replace("D/'sculpt.npy'","H/'Study.npy'").replace("D/'02_AShan.ma'","H/'Neutral.ma'").replace("['arm_R','arm_L','trousers_R','trousers_L']","[p+'_'+s for p in ('arm','glove','index','middle','ringFinger','little','thumb','trousers') for s in ('L','R')]")
exec(code)
make()
c.file(new=True,f=True)
c.file(str(H/'Neutral.ma'),o=True,f=True,executeScriptNodes=False)
print("static",len(c.ls(type='skinCluster')),len(c.ls(type='animCurve')),flush=True)
assert not c.ls(type='skinCluster')
keys=sorted(json.load(open(D/'weights.json')))
p=np.concatenate([np.array(om.MFnMesh(shape(k)).getPoints(om.MSpace.kWorld))[:,:3] for k in keys])
np.save(H/'MayaRest.npy',p)
print('error',abs(p-np.load(H/'Study.npy')).max(),flush=True)
assert abs(p-np.load(H/'Study.npy')).max()<.001
c.select(['C02_'+k for k in keys],r=True);export('Anatomy11/Neutral.fbx')
st.uninitialize()
