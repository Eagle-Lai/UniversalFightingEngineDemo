import sys,os,json,shutil
from pathlib import Path
import numpy as np
import maya.standalone as maya
maya.initialize(name='python')
import maya.cmds as c,maya.mel as mel,maya.api.OpenMaya as om
c.loadPlugin('fbxmaya')
root=Path.cwd();D=root/'ArtSource/HarborV3/Rigging/02_AShan';S=D.parents[1]/'Characters'/D.name
tmp=root/'Temp/AShan2025/relocate'
tmp.mkdir(parents=True,exist_ok=True)
for f in list(S.glob('*.ma'))+list(S.glob('*.png')):shutil.copyfile(f,tmp/f.name)
os.chdir(tmp);c.workspace(dir=str(tmp))
def check(f):
 c.file(new=True,force=True)
 if f.suffix=='.ma':c.file(str(f),o=True,force=True,executeScriptNodes=False)
 else:c.file(str(f),i=True,type='FBX')
 nodes=c.ls(type='mesh',ni=True,l=True)
 res=dict(meshes=len(nodes),vertices=0,quads=0,tris=0,uv=0,normalErrors=0,invalidTangent=0,locators=len(c.ls(type='locator')),textures=[c.getAttr(x+'.fileTextureName')for x in c.ls(type='file')])
 for node in nodes:
  m=om.MFnMesh(om.MSelectionList().add(node).getDagPath(0));res['vertices']+=m.numVertices;res['quads']+=int(sum(np.array(m.getVertices()[0])==4));res['tris']+=len(m.getTriangles()[1])//3;res['uv']+=m.numUVs()
  n=np.array(m.getNormals());t=np.array(m.getTangents())
  res['normalErrors']+=int((~np.isfinite(n).all(1)|(np.linalg.norm(n,axis=1)<.9)).sum());res['invalidTangent']+=int((~np.isfinite(t).all(1)|(np.linalg.norm(t,axis=1)<.001)).sum())
 res['relativeFiles']=all(Path(x).is_file() and Path(x).resolve().parent==tmp for x in res['textures'])
 res['textures']=[Path(x).name for x in res['textures']]
 return res
data={'MA':check(tmp/'02_AShan.ma')}
c.select('AShan_GEO');mel.eval('FBXResetExport; FBXExportInAscii -v true; FBXExportEmbeddedTextures -v false; FBXExportCameras -v false; FBXExportLights -v false; FBXExport -f "'+(tmp/'02_AShan.fbx').as_posix()+'" -s;')
p=tmp/'02_AShan.fbx';raw=p.read_bytes()
for q in [S,tmp]:
 for prefix in [str(q)+chr(92),q.as_posix()+'/',str(q).replace(chr(92),chr(92)*2)+chr(92)*2]:raw=raw.replace(prefix.encode(),b'')
p.write_bytes(raw.replace(str(tmp).encode(),b"."));shutil.copyfile(p,S/p.name);data['FBX']=check(p)
print(data);(S/'validation.json').write_text(json.dumps(data,indent=1))
import maya.standalone as standalone
standalone.uninitialize()



