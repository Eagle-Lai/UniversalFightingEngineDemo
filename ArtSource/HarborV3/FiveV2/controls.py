from bind4 import *
import maya.mel as mel
dest=W/sys.argv[1];dest.mkdir()
for i,(n,h) in roles.items():
 src=W/'Skin04'/(n+'.ma')
 assert json.loads(src.with_suffix('.json').read_text())['reset']<.001
 assert not sum(v[2] for v in json.loads((W/'Stress04'/(n+'.json')).read_text()).values())
 c.file(src.as_posix(),o=True,f=True,executeScriptNodes=False)
 joints=c.ls('J_*',type='joint');P={j[2:]:c.xform(j,ws=True,q=True,t=True) for j in joints}
 c.select(['J_Root',n+'_Model'],r=True)
 mel.eval('FBXResetExport;FBXExportInputConnections -v false;FBXExportSkins -v true;FBXExportConstraints -v false;FBXExportBakeComplexAnimation -v false;')
 mel.eval('FBXExport -f "'+(dest/(n+'.fbx')).as_posix()+'" -s;')
 c.select(cl=True);group=c.group(em=True,n='Controls')
 tree={}
 for j in sorted(joints,key=lambda j:dag(j).fullPathName().count('|')):
  k=j[2:];pa=c.listRelatives(j,p=True);tree[k]=pa[0][2:] if pa else None
  g=c.group(em=True,n='Space_'+k,p='CTRL_'+tree[k] if pa else group)
  c.xform(g,ws=True,t=P[k]);r=32 if k=='Root' else 20 if k in ('Chest','Hip') else 7 if k.startswith(('Elbow','Foot','Knee','Shoulder','Wrist','Head')) else 1.4
  ctrl=c.circle(n='CTRL_'+k,r=r,nr=(0,1,0),ch=False)[0];c.parent(ctrl,g,r=True)
  c.setAttr(ctrl+'.overrideEnabled',1);c.setAttr(ctrl+'.overrideColor',6 if k.endswith('_L') else 13 if k.endswith('_R') else 17)
  for ax in 'XYZ':c.connectAttr(ctrl+'.rotate'+ax,j+'.rotate'+ax)
  if k in ('Root','Hip'):
   add=c.createNode('plusMinusAverage',n='Offset_'+k);c.setAttr(add+'.input3D[0]',*c.getAttr(j+'.t')[0])
   c.connectAttr(ctrl+'.translate',add+'.input3D[1]');c.connectAttr(add+'.output3D',j+'.translate')
  else:
   for ax in 'XYZ':c.setAttr(ctrl+'.translate'+ax,lock=True,keyable=False)
  for ax in 'XYZ':c.setAttr(ctrl+'.scale'+ax,lock=True,keyable=False)
 out=dest/(n+'.ma');c.select(cl=True);c.file(rename=out.as_posix());c.file(save=True,type='mayaAscii')
 c.file(out.as_posix(),o=True,f=True,executeScriptNodes=False)
 for k in P:
  c.setAttr('CTRL_'+k+'.ry',15)
  assert abs(c.getAttr('J_'+k+'.ry')-15)<1e-5
  c.setAttr('CTRL_'+k+'.ry',0)
 (dest/(n+'.json')).write_text(json.dumps(dict(pos=P,parent=tree),indent=1))
 c.file(new=True,f=True);c.file(out.with_suffix('.fbx').as_posix(),i=True,type='FBX',executeScriptNodes=False)
 sk=len(c.ls(type='skinCluster'));bb=c.exactWorldBoundingBox(c.ls(type='mesh',ni=True,l=True))
 print('VERIFY',n,len(joints),len(c.ls(type='joint')),sk,bb,flush=True)
 assert sk==len(json.loads((W/(n+'.parts3')).read_text())['meshes']) and abs(bb[4]-h)<.01 and len(joints)==len(c.ls(type='joint'))
ms.uninitialize()
