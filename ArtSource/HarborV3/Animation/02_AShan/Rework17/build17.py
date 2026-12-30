from skin import *
import maya.standalone as st
st.initialize()
import maya.cmds as c,maya.api.OpenMaya as om,maya.api.OpenMayaAnim as oma
c.evaluationManager(mode='off');c.undoInfo(state=False)
def dag(n):return om.MSelectionList().add(n).getDagPath(0)
def mesh(n):return dag(c.listRelatives('C02_'+n,s=True,ni=True,f=True)[0])
limbs=['arm_L','arm_R','trousers_L','trousers_R']
for scene in ['02_AShan','Rig','Motion']:
 c.file(str(D/'Before'/(scene+'.ma')),o=True,f=True,executeScriptNodes=False,prompt=False)
 for k in limbs:
  obj='C02_'+k;dest=mesh(k);s=part(k)
  if scene!='02_AShan':
   sc=next(x for x in c.listHistory(obj) if c.nodeType(x)=='skinCluster')
   fn=oma.MFnSkinCluster(om.MSelectionList().add(sc).getDependNode(0))
   geo=fn.getInputGeometry()[0]
   labs=[i.partialPathName().split('|')[-1][2:] for i in fn.influenceObjects()]
   js,ws=weights[k];vals=np.zeros((len(ws),len(labs)))
   for j,col in zip(js,np.array(ws).T):
    if col.max()>0:vals[:,labs.index(j)]=col
   comp=om.MFnSingleIndexedComponent();co=comp.create(om.MFn.kMeshVertComponent);comp.addElements(list(range(len(ws))))
   fn.setWeights(dest,co,om.MIntArray(list(range(len(labs)))),om.MDoubleArray(vals.flatten().tolist()),False)
  else:geo=dest
  mf=om.MFnMesh(geo)
  assert np.max(abs(np.array(mf.getPoints())[:,:3]-np.load('Before/sculpt.npy')[s]))<.001,k
  mf.setPoints(om.MPointArray(v[s].tolist()));mf.updateSurface()
 c.dgdirty(allPlugs=True)
 out=str(D/(scene+'.ma'));c.file(rename=out);c.file(save=True,type='mayaAscii',force=True)
 c.file(out,o=True,f=True,executeScriptNodes=False,prompt=False)
 err=0
 for t in ([r['start']+max(0,int(r['first'] or 1)-1) for r in rows] if scene=='Motion' else [0]):
  c.currentTime(t);p=skin(t) if scene=='Motion' else v
  for k in limbs:err=max(err,np.max(abs(np.array(om.MFnMesh(mesh(k)).getPoints(om.MSpace.kWorld))[:,:3]-p[part(k)])))
 print('RESULT',scene,err,flush=True);assert err<.001
st.uninitialize()
