from pathlib import Path
import os,hashlib,shutil,json
import maya.standalone as st
st.initialize(name='python')
import maya.cmds as c
c.loadPlugin('fbxmaya')
H=Path(__file__).resolve().parent;C=H.parent
qa=C.parents[3]/'Temp/AShanRest12Package/02_AShan'
os.chdir(qa);c.workspace(str(qa),openWorkspace=True)
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
check={}
for name in ['02_AShan.ma','02_AShan.fbx']:
 f=qa/name
 assert digest(f)==digest(H/name)
 c.file(new=True,force=True)
 if f.suffix=='.ma':c.file(f.as_posix(),o=True,f=True,prompt=False,executeScriptNodes=False)
 else:c.file(f.as_posix(),i=True,type='FBX',ignoreVersion=True,namespace=':')
 ts=[Path(c.getAttr(x+'.fileTextureName')).resolve()for x in c.ls(type='file')]
 assert len(ts)>=3 and all(t.is_file() and t.parent==qa for t in ts),ts
 assert len(c.ls(type='mesh',ni=True))==68 and not c.ls(type='animCurve') and not c.ls(type='joint') and not c.ls(type='skinCluster')
 check[name]=dict(sha256=digest(f),textures=[p.name for p in ts],meshes=68)
 print('isolated',name,check[name],flush=True)
st.uninitialize()
names=['02_AShan.ma','02_AShan.fbx','validation.json']
assert all(digest(C/k)==digest(H/'Before'/k) for k in names)
for k in names:
 shutil.copyfile(H/k,C/k)
 assert digest(H/k)==digest(C/k)
(H/'published.json').write_text(json.dumps(check,indent=2))
print('static only, published')
