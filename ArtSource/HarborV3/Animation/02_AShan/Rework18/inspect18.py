from skin import *
import maya.standalone as st
st.initialize()
import maya.cmds as c,maya.api.OpenMaya as om
c.file(str(D/'Before/02_AShan.ma'),o=True,f=True,executeScriptNodes=False)
print('probe',hasattr(om.MFnMesh,'copyInPlace'),hasattr(om.MFnMesh,'createInPlace'))
for k in ['arm_L','arm_R','trousers_L','trousers_R']:
 obj='C02_'+k
 m=om.MFnMesh(om.MSelectionList().add(c.listRelatives(obj,s=True,ni=True,f=True)[0]).getDagPath(0))
 faces,idx=map(np.array,m.getVertices());counts,ui=map(np.array,m.getAssignedUVs());uv=np.array(m.getUVs()).T
 print('probe',k,np.unique(faces,return_counts=True),idx[:8],idx[4*220:4*220+8],len(uv),np.max(abs(np.array(m.getPoints())[:,:3]-v[part(k)])))
 assert np.array_equal(counts,faces)
 np.savez(k+'.npz',faces=faces,idx=idx,ui=ui,uv=uv)
st.uninitialize()
