from bind4 import *
import maya.mel as mel
def curve(attr,times,values,rot):
 plug=om.MSelectionList().add(attr).getPlug(0)
 fn=oa.MFnAnimCurve();fn.create(plug,fn.kAnimCurveTA if rot else fn.kAnimCurveTL)
 tm=om.MTimeArray([om.MTime(t,om.MTime.uiUnit()) for t in times])
 fn.addKeys(tm,om.MDoubleArray([math.radians(x) for x in values] if rot else values),fn.kTangentLinear,fn.kTangentLinear)
def populate(rows,motions,rig):
 c.file(new=True,f=True);c.currentUnit(time='ntscf')
 n=rig.stem;D=json.loads(rig.with_suffix('.json').read_text())
 c.file(rig.as_posix(),reference=True,namespace='F',executeScriptNodes=False)
 c.setAttr('F:Controls.visibility',0)
 for key in sorted(set().union(*motions)):
  rot=key!='offset';k=key if rot else 'Hip'
  for j,axis in enumerate('XYZ'):
   times=[];values=[]
   for r,m in zip(rows,motions):
    begin=r['start'];v=[p[j] for p in m[key]] if key in m else [0]*r['total']
    assert len(v)==r['total']
    for a in range(len(v)):
     if a and a<len(v)-1 and v[a-1]==v[a]==v[a+1]:continue
     times.append(begin+a);values.append(v[a])
    times.append(begin+len(v));values.append(v[-1])
   if min(values)==max(values)==0:continue
   curve('F:CTRL_'+k+('.rotate' if rot else '.translate')+axis,times,values,rot)
 end=rows[-1]['start']+rows[-1]['total'];c.playbackOptions(min=1,max=end,ast=1,aet=end);c.currentTime(1)
def export(dest,n,rows):
 keys=sorted({r['start']+f-1 for r in rows for f in [1,*r['at'],r['total'],r['total']+1]})
 def sample(prefix):
  result=[]
  for t in keys:
   c.currentTime(t,update=False)
   result.append([c.xform(prefix+'J_'+k,q=True,ws=True,t=True) for k in ['Wrist_L','Wrist_R','Foot_L','Foot_R','Head']])
  return result
 def diff(a,b):return max(math.dist(x,y) for v,w in zip(a,b) for x,y in zip(v,w))
 out=dest/(n+'.ma');assert not out.exists()
 c.file(rename=out.as_posix());c.file(save=True,type='mayaAscii');ref=sample('F:')
 c.file(out.as_posix(),o=True,f=True,executeScriptNodes=False)
 back=sample('F:');e=diff(ref,back);print('REOPEN',n,e,len(keys),flush=True);assert e<.005 and math.dist(*[v[0] for v in back[:2]])>=0
 assert max(math.dist(p[0],back[0][0]) for p in back)>20
 end=rows[-1]['start']+rows[-1]['total']
 c.select('F:J_Root',r=True)
 mel.eval('FBXResetExport;FBXExportBakeComplexAnimation -v true;FBXExportBakeComplexStart -v 1;FBXExportBakeComplexEnd -v %d;FBXExportBakeComplexStep -v 1;FBXExportBakeResampleAnimation -v true;FBXExportConstraints -v false;FBXExportInputConnections -v false;FBXExportAnimationOnly -v true;'%end)
 mel.eval('FBXExport -f "'+out.with_suffix('.fbx').as_posix()+'" -s;')
 c.file(new=True,f=True);c.currentUnit(time='ntscf');c.file(out.with_suffix('.fbx').as_posix(),i=True,type='FBX',executeScriptNodes=False)
 root=c.ls('*:J_Root','J_Root')[0];pre=root[:-6]
 fbx=sample(pre);ef=diff(ref,fbx);print('FBX',n,ef,len(c.ls(type='animCurve')),flush=True)
 (dest/(n+'.check')).write_text(json.dumps(dict(keys=keys,ma=e,fbx=ef,samples=fbx)))
 assert ef<.05
if __name__=='__main__':
 dest=W/sys.argv[2];dest.mkdir();book=json.loads((W/'book.json').read_text('utf8'))
 c.evaluationManager(mode='off');c.undoInfo(state=False)
 for i,(n,h) in roles.items():
  rows=book[str(i)];motions=json.loads((W/sys.argv[1]/(n+'.json')).read_text())
  populate(rows,motions,W/'Rig04'/(n+'.ma'));export(dest,n,rows)
 ms.uninitialize()
