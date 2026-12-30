from bake2 import *
import struct,base64
dest=W/sys.argv[1];dest.mkdir()
B=json.loads((W/'book.json').read_text('utf8'))
c.evaluationManager(mode='off');c.undoInfo(state=False)
for i,(n,h) in roles.items():
 c.file((W/'Rig04'/(n+'.ma')).as_posix(),o=True,f=True,executeScriptNodes=False)
 tags=c.ls(type='joint');idx={k:j for j,k in enumerate(tags)}
 bind=[om.MMatrix(c.xform(j,ws=True,q=True,matrix=True)).inverse() for j in tags]
 meshes=json.loads((W/(n+'.parts3')).read_text())['meshes']
 data=bytearray()
 for k,r in meshes.items():
  sh=shape(label(k));fn=om.MFnMesh(sh)
  sk=oa.MFnSkinCluster(om.MSelectionList().add('SK_'+label(k)).getDependNode(0))
  ic=om.MFnSingleIndexedComponent();comp=ic.create(om.MFn.kMeshVertComponent);ic.setCompleteData(fn.numVertices)
  weights,nb=sk.getWeights(sh,comp);ids=[idx[x.partialPathName()] for x in sk.influenceObjects()]
  p=fn.getPoints();vn=fn.getVertexNormals(True);tc,tri=fn.getTriangles();uvs=fn.getUVs();verts=[]
  for j in range(len(p)):
   b=sorted([(weights[j*nb+v],ids[v]) for v in range(nb)],reverse=True);assert sum(u for u,v in b[2:])<.001
   verts.append((p[j].x,p[j].y,p[j].z,vn[j].x,vn[j].y,vn[j].z,b[0][1],b[1][1] if nb>1 else 0,b[0][0]))
  start=0
  for f,cnt in enumerate(tc):
   v=fn.getPolygonVertices(f);lu={u:fn.getPolygonUVid(f,j) for j,u in enumerate(v)}
   for j in tri[start:start+cnt*3]:
    a=lu[j];data.extend(struct.pack('<14f',*verts[j],uvs[0][a],uvs[1][a],*r.get('color',[-1,0,0])))
   start+=cnt*3
 path=W/'Bake04'/(n+'.fbx')
 c.file(new=True,f=True);c.currentUnit(time='ntscf');c.file(path.as_posix(),i=True,type='FBX',executeScriptNodes=False)
 prefix=c.ls('*:J_Root','J_Root')[0][:-6]
 paths=[dag(prefix+k) for k in tags];mats=bytearray()
 for t in range(1,sum(r['total']+1 for r in B[str(i)])+1):
  c.currentTime(t)
  for b,node in zip(bind,paths):
   m=list(b*node.inclusiveMatrix())
   mats.extend(struct.pack('<12h',*[round(m[j]* (30000 if j<12 else 40)) for j in (0,1,2,4,5,6,8,9,10,12,13,14)]))
 enc=lambda x:base64.b64encode(x).decode()
 (dest/(n+'.js')).write_text('put('+str(i)+','+str(len(tags))+',"'+enc(data)+'","'+enc(mats)+'")')
 print('STAGE',n,len(data)//56,len(mats),flush=True)
ms.uninitialize()
