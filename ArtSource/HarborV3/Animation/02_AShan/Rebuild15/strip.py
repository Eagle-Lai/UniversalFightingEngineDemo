from pathlib import Path
import json,hashlib,shutil,os
import maya.standalone as st
st.initialize()
import maya.cmds as c
D=Path(__file__).resolve().parent;W=D.parent;ref=W/'Rig14';rig=D.parents[2]/'Rigging'/'02_AShan'
assert D.name=='Rebuild15' and not (D/'Cleared.json').exists()
os.chdir(D)
c.undoInfo(state=False);c.evaluationManager(mode='off')
plan=json.load(open(rig/'skeleton.json'))
removed={}
for path,source,out in [(W/'Motion.ma',ref/'Motion.ma','ClearLibrary.ma'),(rig/'Motion.ma',ref/'Stress14.ma','ClearReview.ma')]:
 assert path.read_bytes()==source.read_bytes()
 c.file(str(path),o=True,f=True,prompt=False,executeScriptNodes=False)
 js=c.ls(type='joint')
 assert set(js)=={'J_'+k for k in plan}
 old=c.ls(type='animCurve');n=c.keyframe(old,q=True,keyframeCount=True);assert n
 c.delete(old)
 for name,(pa,p) in plan.items():
  c.setAttr('J_'+name+'.rotate',0,0,0)
  c.setAttr('J_'+name+'.translate',*[x-y for x,y in zip(p,plan[pa][1] if pa else [0,0,0])])
 c.playbackOptions(min=0,max=1,ast=0,aet=1);c.currentTime(0)
 c.file(rename=str(D/out));c.file(save=True,type='mayaAscii',force=True)
 c.file(str(D/out),o=True,f=True,prompt=False,executeScriptNodes=False)
 assert not c.ls(type='animCurve') and len(c.ls(type='skinCluster'))==68
 removed[out]=dict(curves=len(old),keys=n,after=0,bones=len(js))
 print(out,removed[out],flush=True)
for path,source,out in [(W/'Motion.ma',ref/'Motion.ma','ClearLibrary.ma'),(rig/'Motion.ma',ref/'Stress14.ma','ClearReview.ma')]:
 assert source.read_bytes()==path.read_bytes()
 shutil.copyfile(D/out,path)
json.dump(removed,open('Cleared.json','w'),indent=2)
st.uninitialize()
