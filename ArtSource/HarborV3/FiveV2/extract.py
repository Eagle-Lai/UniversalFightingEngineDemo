from pathlib import Path
import os,sys,json,hashlib
import maya.standalone as ms
ms.initialize()
import maya.cmds as c,maya.api.OpenMaya as om,maya.api.OpenMayaAnim as oa
W=Path(__file__).resolve().parent
assert c.about(v=True)=='2025' and not c.file(q=True,sn=True)
c.loadPlugin('fbxmaya')
roles={0:('ChenZhong',202),1:('LuShu',190),3:('FeiZhe',177),4:('ZhuoYa',196),5:('TaoXi',168)}
def dag(k):return om.MSelectionList().add(k).getDagPath(0)
def inspect(i):
 n,h=roles[i];root=Path('Assets/HarborV3').resolve()/n
 src=root/(n+'.fbx')
 c.file(src.as_posix(),i=True,type='FBX',executeScriptNodes=False)
 sh,=c.ls(type='mesh',ni=True,l=True)
 sk,=c.ls(type='skinCluster')
 skin=oa.MFnSkinCluster(om.MSelectionList().add(sk).getDependNode(0))
 joints=[x.partialPathName() for x in skin.influenceObjects()]
 geo=dag(sh);fn=om.MFnMesh(geo);bb=c.exactWorldBoundingBox(sh)
 s=h/(bb[4]-bb[1])
 def pos(p):return [round(x*s,5) for x in [p[0],p[1]-bb[1],p[2]]]
 pts=list(map(pos,fn.getPoints(om.MSpace.kWorld)))
 ids=om.MFnSingleIndexedComponent();comp=ids.create(om.MFn.kMeshVertComponent);ids.setCompleteData(len(pts))
 wt,nj=skin.getWeights(geo,comp)
 weights=[[(k,round(w,7)) for k,w in enumerate(wt[j:j+nj]) if w>1e-7] for j in range(0,len(wt),nj)]
 u,v=fn.getUVs();counts,idx=fn.getVertices();uc,uv=fn.getAssignedUVs()
 assert list(counts)==list(uc) , (set(counts),set(uc))
 data=dict(role=n,height=h,bbox=bb,points=pts,joints=joints,bind=[pos(c.xform(j,q=True,ws=True,t=True)) for j in joints],weights=weights,counts=list(counts),faces=list(idx),uv=list(zip(u,v)),uvId=list(uv),sha=hashlib.sha256(src.read_bytes()).hexdigest(),plugin=c.pluginInfo('fbxmaya',q=True,v=True))
 with (W/(n+'.json')).open('x') as f:json.dump(data,f)
 print(n,bb,len(pts),len(joints),flush=True)
if __name__=='__main__':
 for i in roles:
  inspect(i)
  c.file(new=True,f=True)
 ms.uninitialize()

