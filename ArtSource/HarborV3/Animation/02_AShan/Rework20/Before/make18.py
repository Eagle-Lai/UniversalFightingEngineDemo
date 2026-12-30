from skin18 import *
import maya.standalone as st
st.initialize()
import maya.cmds as c,maya.api.OpenMaya as om,maya.api.OpenMayaAnim as oma
c.evaluationManager(mode='off');c.undoInfo(state=False)
def meshpath(k):return om.MSelectionList().add(c.listRelatives('C02_'+k,s=True,ni=True,f=True)[0]).getDagPath(0)
limbs=['arm_L','arm_R','trousers_L','trousers_R']
def info(k):
 dest=meshpath(k);sc=next(x for x in c.listHistory('C02_'+k) if c.nodeType(x)=='skinCluster')
 fn=oma.MFnSkinCluster(om.MSelectionList().add(sc).getDependNode(0))
 labs=[i.partialPathName().split('|')[-1][2:] for i in fn.influenceObjects()]
 js,ws=weights[k];vals=np.zeros((len(ws),len(labs)))
 for j,col in zip(js,np.array(ws).T):
  if col.max()>0:vals[:,labs.index(j)]=col
 comp=om.MFnSingleIndexedComponent();co=comp.create(om.MFn.kMeshVertComponent);comp.addElements(list(range(len(ws))))
 return dest,sc,fn,co,vals
for scene in ['02_AShan','Rig','Motion']:
 out=str(D/(scene+'.ma'))
 if scene!='02_AShan':
  c.file(str(D/'Before'/(scene+'.ma')),o=True,f=True,executeScriptNodes=False,prompt=False)
  for k in limbs:
   dest,sc,fn,co,vals=info(k)
   mf=om.MFnMesh(fn.getInputGeometry()[0]);data=np.load(k+'18.npz')
   counts,idx,ui,uv=[data[x] for x in ['counts','idx','ui','uv']]
   for ii in c.getAttr(mf.name()+'.pnts',multiIndices=True) or []:c.setAttr(mf.name()+'.pnts[%d]'%ii,0,0,0,type='float3')
   mf.createInPlace(om.MPointArray(v[part(k)].tolist()),counts.tolist(),idx.tolist())
   mf.clearUVs();mf.setUVs(*uv.T.tolist());mf.assignUVs(counts.tolist(),ui.tolist());mf.updateSurface()
   c.setAttr(sc+'.maintainMaxInfluences',False);c.setAttr(sc+'.maxInfluences',4)
   c.dgdirty(allPlugs=True);print('INPUT',k,om.MFnMesh(dest).numVertices,flush=True)
   fn.setWeights(dest,co,om.MIntArray(list(range(vals.shape[1]))),om.MDoubleArray(vals.flatten().tolist()),False)
  c.dgdirty(allPlugs=True);c.file(rename=out);c.file(save=True,type='mayaAscii',force=True)
 c.file(out,o=True,f=True,executeScriptNodes=False,prompt=False)
 for k in limbs:
  m=om.MFnMesh(meshpath(k));z=np.load(k+'18.npz')
  assert np.array_equal(m.getVertices()[1],z['idx']) and np.array_equal(m.getAssignedUVs()[1],z['ui'])
  if scene!='02_AShan':
   dest,sc,fn,co,vals=info(k);err=np.max(abs(np.array(fn.getWeights(dest,co)[0])-vals.flatten()))
   print('WEIGHT',scene,k,err,flush=True);assert err<1e-5
 err=0
 for t in ([r['start']+max(0,int(r['first'] or 1)-1) for r in rows] if scene=='Motion' else [0]):
  c.currentTime(t);p=skin(t) if scene=='Motion' else v
  for k in limbs:err=max(err,np.max(abs(np.array(om.MFnMesh(meshpath(k)).getPoints(om.MSpace.kWorld))[:,:3]-p[part(k)])))
 print('RESULT',scene,err,flush=True);assert err<.001
st.uninitialize()

