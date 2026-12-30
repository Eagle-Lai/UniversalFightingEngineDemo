from bake2 import *
import struct
c.evaluationManager(mode='off');c.undoInfo(state=False)
B=json.loads((W/'book.json').read_text('utf8'));dest=W/sys.argv[1];dest.mkdir()
for i,(n,h) in roles.items():
 p=W/'Bake05'/(n+'.fbx');assert json.loads(p.with_suffix('.check').read_text())['fbx']<.001
 def load(path):
  c.file(new=True,f=True);c.currentUnit(time='ntscf');c.file(path.as_posix(),i=True,type='FBX',executeScriptNodes=False)
  return sorted(c.ls('F:J_*',type='transform',l=True) if c.objExists('F:J_Root') else c.ls(type='joint',l=True))
 model=load(W/'Rig04'/p.name);original=load(p)
 assert sorted(k.replace('F:','') for k in original)==model,(model[:2],original[:2])
 for path in sorted(original,key=len):
  node=path.split(':')[-1];parent=path.split('|')[-2].split(':')[-1]
  c.createNode('joint',n=node,**({'p':parent} if parent else {}))
  for prop in ['translate','rotate','scale']:
   for ax in 'XYZ':
    attr=prop+ax;src=c.listConnections(path+'.'+attr,s=True,d=False,p=True)
    if src:c.connectAttr(src[0],node+'.'+attr)
    else:c.setAttr(node+'.'+attr,c.getAttr(path+'.'+attr))
 assert sorted(c.ls(type='joint',l=True))==model
 out=dest/p.name;c.select('J_Root',r=True)
 mel.eval('FBXResetExport;FBXExportBakeComplexAnimation -v false;FBXExportConstraints -v false;FBXExport -f "'+out.as_posix()+'" -s;')
 assert load(out)==model
 names=['Hip','Spine','Chest','Neck','Head']+[k+s for s in ['_L','_R'] for k in ['Shoulder','Elbow','Wrist','Thigh','Knee','Foot','Toe']]
 nodes=[dag('J_'+k) for k in names];ref=(W/'Tracks05'/('%02d.bin'%i)).read_bytes()
 err=0
 for j,vals in enumerate(struct.iter_unpack('<57h',ref)):
  c.currentTime(j+1)
  xyz=[x for q in nodes for x in list(q.inclusiveMatrix())[12:15]]
  err=max(err,max(abs(x-y*.1) for x,y in zip(xyz,vals)))
 print('MATCH',n,len(model),j+1,err,flush=True);assert err<.052
 out.with_suffix('.json').write_text(json.dumps(dict(paths=model,frames=j+1,maxAxisCm=err,rows=B[str(i)]),ensure_ascii=False),encoding='utf8')
ms.uninitialize()

