from skin import *
import maya.standalone as st
st.initialize()
import maya.cmds as c,maya.api.OpenMaya as om
c.evaluationManager(mode='off')
for scene in ['02_AShan','Rig','Motion']:
 c.file(str(D/'Before'/(scene+'.ma')),open=True,force=True,executeScriptNodes=False,prompt=False)
 print('CHECK',scene,c.about(version=True),len(c.ls(type='joint')),len(c.ls(type='skinCluster')),c.currentUnit(q=True,time=True))
 for k in ['arm_L','arm_R','trousers_L','trousers_R']:
  obj='C02_'+k
  fn=om.MFnMesh(om.MSelectionList().add(c.listRelatives(obj,s=True,ni=True,f=True)[0]).getDagPath(0))
  err=[]
  for t in ([1,frame('28',6),frame('86',20),frame('36',10)] if scene=='Motion' else [0]):
   c.currentTime(t)
   err.append(np.max(abs(np.array(fn.getPoints(om.MSpace.kWorld))[:,:3]-(skin(t) if scene=='Motion' else v)[part(k)])))
  print('CHECK',k,fn.numVertices,fn.numPolygons,fn.numUVs(),len(c.polyInfo(obj,nmv=True,nme=True,lf=True) or []),max(err))
st.uninitialize()
