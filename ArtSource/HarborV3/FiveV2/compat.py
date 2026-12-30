from bake2 import *
c.evaluationManager(mode='off');c.undoInfo(state=False)
B=json.loads((W/'book.json').read_text('utf8'));dest=W/sys.argv[1];dest.mkdir()
A=Path('Assets/New_Model/HarborV3').resolve()
for path in [*sorted((A/'Animation').glob('*Reactions.fbx')),A/'02_AShan/Moves02/Motion.fbx']:
 n=path.stem.split('_Reactions')[0] if path.stem!='Motion' else '02_AShan';i=int(n[:2])
 src=json.loads((path.with_suffix('.json') if i!=2 else path.parent/'clips.json').read_text(encoding='utf-8-sig'))['rows']
 c.file(new=True,f=True);c.currentUnit(time='ntscf');c.file(path.as_posix(),i=True,type='FBX',executeScriptNodes=False)
 js=sorted(c.ls(type='joint'),key=lambda k:dag(k).fullPathName().count('|'))
 assert 'J_root' in js and 'J_pelvis' in js,js[:6]
 attrs=sorted({p for a in c.ls(type='animCurve') for p in (c.listConnections(a,s=False,d=True,p=True) or []) if p.split('.')[0] in js and ('.rotate' in p or '.translate' in p)})
 plugs=[om.MSelectionList().add(k).getPlug(0) for k in attrs]
 assert len(attrs)>25
 skeleton=[(k,(c.listRelatives(k,p=True) or [None])[0],{a:c.getAttr(k+'.'+a)[0] for a in ('jointOrient','t','r','s','rotateAxis')},c.getAttr(k+'.rotateOrder')) for k in js]
 times=[];tracks=[];manifest=[]
 for m in B[str(i)]:
  k=m['id'];b=int(k[1:3]);num=int(k[-2:]);old=next(r for r in src if r['id']==('V09' if i==9 and num==51 else 'V06')+k[-3:])
  hit=m['at'][0];N=m['total'];e=old['at'][0]
  manifest.append([k,old['id'],m['start'],N,hit])
  for f in range(1,N+2):
   u=min(f,N);r=(u-1)/(hit-1) if u<=hit else (u-hit)/(N-hit)
   w=math.sin(math.pi*r)**2;phase=r+w*{0:.03,1:-.025,3:.066,4:-.052,5:.044}[b]
   c.currentTime(old['start']+(e-1)*phase if u<=hit else old['start']+e-1+(old['total']-e)*phase)
   vals=[p.asDouble()*(180/math.pi if '.rotate' in a else 1) for p,a in zip(plugs,attrs)]
   amp={0:1.25,1:.81,3:-.68,4:1.13,5:-.43}[b]
   for a,v in [('J_root.translateY',max(0,amp+1)*(6 if num>50 else 3) if u<=hit else 1.5),('J_root.translateZ',amp*(8 if num%2 else -7)),('J_chest.rotateY',amp*(14 if num%2 else -17)),('J_elbow_L.rotateX',-7*amp),('J_shoulder_R.rotateZ',amp*11)]:
    if a in attrs:vals[attrs.index(a)]+=v*w
   times.append(m['start']+f-1);tracks.append(vals)
 c.file(new=True,f=True);c.currentUnit(time='ntscf')
 for k,parent,params,order in skeleton:
  c.createNode('joint',n=k,**({'p':parent} if parent in js else {}));c.setAttr(k+'.rotateOrder',order)
  for attr,val in params.items():c.setAttr(k+'.'+attr,*val)
 for a,v in zip(attrs,zip(*tracks)):curve(a,times,v,'.rotate' in a)
 c.playbackOptions(min=1,max=times[-1],ast=1,aet=times[-1]);c.currentTime(1)
 out=dest/(n+'.ma');c.file(rename=out.as_posix());c.file(save=True,type='mayaAscii')
 def sample():
  pts=[]
  for t in times:c.currentTime(t);pts.append(c.xform('J_pelvis',q=True,ws=True,t=True))
  return pts
 ref=sample();c.file(out.as_posix(),o=True,f=True,executeScriptNodes=False);back=sample()
 c.select('J_root',r=True);mel.eval('FBXResetExport;FBXExportBakeComplexAnimation -v false;FBXExportConstraints -v false;FBXExport -f "'+out.with_suffix('.fbx').as_posix()+'" -s;')
 c.file(new=True,f=True);c.currentUnit(time='ntscf');c.file(out.with_suffix('.fbx').as_posix(),i=True,type='FBX',executeScriptNodes=False)
 fbx=sample();err=max(math.dist(x,y) for s in (back,fbx) for x,y in zip(ref,s))
 print('VERIFY',n,len(attrs),len(times),err,flush=True)
 assert err<.01 and max(math.dist(x,ref[0]) for x in ref)>10
 (dest/(n+'.json')).write_text(json.dumps(dict(maxError=err,clips=manifest,samples=fbx)))
ms.uninitialize()
