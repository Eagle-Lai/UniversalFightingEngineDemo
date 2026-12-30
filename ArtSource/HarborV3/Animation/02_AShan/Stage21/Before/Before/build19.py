from pathlib import Path
exec(Path('Before/make18.py').read_text(encoding='utf-8-sig').split('for scene in')[0])
drivers=json.load(open('drivers.json'));c.loadPlugin('fbxmaya')
import maya.mel as mel
def export(file):
 mel.eval('FBXResetExport; FBXExportInAscii -v false; FBXExportInputConnections -v true; FBXExportEmbeddedTextures -v false; FBXExportSmoothingGroups -v true; FBXExportTriangulate -v false; FBXExportCameras -v false; FBXExportLights -v false; FBXExportBakeComplexAnimation -v false; FBXExportConstraints -v false; FBXExportSkins -v true;')
 mel.eval('FBXExport -f "'+(D/file).as_posix()+'" -s;')
for scene in ['02_AShan','Rig','Motion']:
 c.file(str(D/'Before'/(scene+'.ma')),o=True,f=True,executeScriptNodes=False,prompt=False)
 for k in limbs:
  if scene=='02_AShan':mf=om.MFnMesh(meshpath(k))
  else:
   dest,sc,fn,co,vals=info(k);mf=om.MFnMesh(fn.getInputGeometry()[0])
   fn.setWeights(dest,co,om.MIntArray(list(range(vals.shape[1]))),om.MDoubleArray(vals.flatten().tolist()),False)
  mf.setPoints(om.MPointArray(v[part(k)].tolist()));mf.updateSurface()
 if scene!='02_AShan':
  for key,(driver,x,y) in drivers.items():
   for h,ch in enumerate(['ty','tz']):
    attr='J_'+key+'.'+ch;val=c.getAttr(attr)
    if scene=='Rig':
     for angle,off in zip(x,y):c.setDrivenKeyframe(attr,cd='J_'+driver+'.rx',dv=angle,v=val+off[h],itt='linear',ott='linear')
    else:
     plug=om.MSelectionList().add(attr).getPlug(0)
     ac=oma.MFnAnimCurve();ac.create(plug,ac.kAnimCurveTL)
     seq=Z['data'][:,names.index(key),h+1];times=om.MTimeArray([om.MTime(t,om.MTime.uiUnit()) for t in range(len(seq))])
     ac.addKeys(times,om.MDoubleArray(seq.tolist()),ac.kTangentLinear,ac.kTangentLinear)
 c.dgdirty(allPlugs=True)
 out=str(D/(scene+'.ma'));c.file(rename=out);c.file(save=True,type='mayaAscii',force=True)
 c.file(out,o=True,f=True,executeScriptNodes=False,prompt=False)
 for k in limbs:
  m=om.MFnMesh(meshpath(k));z=np.load('Before/'+k+'18.npz')
  assert np.array_equal(m.getVertices()[1],z['idx']) and np.array_equal(m.getAssignedUVs()[1],z['ui'])
  if scene!='02_AShan':
   dest,sc,fn,co,vals=info(k);err=np.max(abs(np.array(fn.getWeights(dest,co)[0])-vals.flatten()))
   print('WEIGHT',scene,k,err,flush=True);assert err<1e-5
 err=0
 for t in ([r['start']+max(0,int(r['first'] or 1)-1) for r in rows] if scene=='Motion' else [0]):
  c.currentTime(t);p=skin(t) if scene=='Motion' else v
  for k in limbs:err=max(err,np.max(abs(np.array(om.MFnMesh(meshpath(k)).getPoints(om.MSpace.kWorld))[:,:3]-p[part(k)])))
 print('RESULT',scene,err,flush=True);assert err<.001
 if scene=='Rig':
  for key,(driver,x,y) in drivers.items():
   for h,ch in enumerate(['ty','tz']):
    attr='J_'+key+'.'+ch;source=c.listConnections(attr,s=True,d=False,type='animCurve')[0]
    assert c.keyframe(source,q=True,kc=True)==len(x)
    print('DRIVER',source,c.keyframe(source,q=True,vc=True)[-1])
 if scene=='Motion':
  c.select('J_root',r=True);export('Motion.fbx')
  c.cutKey(c.ls(type='joint'),clear=True)
  for name,(pa,pt) in json.load(open('skeleton.json')).items():
   c.setAttr('J_'+name+'.rotate',0,0,0);c.setAttr('J_'+name+'.translate',*(np.array(pt)-(P[names.index(pa)] if pa else 0)))
  c.select(['J_root']+['C02_'+k for k in weights],r=True);export('Skin.fbx')
st.uninitialize()
