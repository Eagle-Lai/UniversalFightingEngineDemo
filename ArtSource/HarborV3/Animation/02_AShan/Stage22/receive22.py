from pathlib import Path
import maya.standalone as st
st.initialize()
import maya.cmds as c,maya.mel as mel,maya.api.OpenMaya as om
import math,json,numpy as np,csv
c.loadPlugin('fbxmaya');c.evaluationManager(mode='off');c.undoInfo(state=False)
D=Path.cwd();base=D.parents[4]/'Assets/New_Model/HarborV3/Animation'
folder=D/'V02';folder.mkdir(exist_ok=True)
allrows=json.load(open('clips.json',encoding='utf8'))['rows']
with open('Victim24.csv','w',newline='',encoding='utf-8-sig') as f:
 wr=csv.writer(f);wr.writerow(['key','start','total','impact','peak_cm','landing_cm','reopen_cm'])
 for path in sorted(base.glob('*Reactions.fbx')):
  unit=path.stem.split('_Reactions')[0];num=int(unit[:2])
  c.file(new=True,f=True);c.currentUnit(time='ntscf');c.file(str(path),i=True,type='FBX',prompt=False)
  assert c.objExists('J_root') and c.objExists('J_pelvis')
  src=json.load(open(D.parents[1]/(unit+'_Reactions')/'clips.json',encoding='utf8'))['rows']
  curves=c.ls(type='animCurve');attrs=sorted(set(i for cr in curves for i in (c.listConnections(cr,s=False,d=True,p=True)or[]) if i.startswith('J_') and ('.translate' in i or '.rotate' in i)))
  assert len(attrs)>26,len(attrs)
  plugs=[om.MSelectionList().add(a).getPlug(0) for a in attrs]
  keys=[];dest=[];offset=1
  for idx,code in enumerate(['C21','C22','C51','C52']):
   row=next(x for x in src if x['id']==('V09' if num==9 and code=='C51' else 'V06')+code);target=next(x for x in allrows if x['id']==code)
   h=target['at'][0];n=target['total'];event=row['at'][0];name=unit+'_V02'+code
   for frame in range(1,n+2):
    t=min(frame,n)
    ratio=(t-1)/(h-1) if t<=h else (t-h)/(n-h)
    phase=ratio+.10*math.sin(math.pi*ratio)*(ratio-.28)
    stamp=(row['start']+(event-1)*phase if t<=h else row['start']+event-1+(row['total']-event)*phase)
    c.currentTime(stamp);vals=[p.asDouble()*(180/math.pi if '.rotate' in a else 1) for a,p in zip(attrs,plugs)]
    # Redirect the pelvis before impact, preserve the grounded landing silhouette.
    wave=math.sin(math.pi*ratio)**2
    pre=t<h
    amp=(.90+.04*(num-6))
    for attr,delta in [('J_root.translateY',[7,11,-3,13][idx]*amp if pre else 1.7),('J_root.translateZ',([8,-11,15,-13][idx]*amp if pre else [-5,6,-7,8][idx])),('J_root.translateX',(num-8)*1.6 if pre else 0),('J_chest.rotateY',[14,-18,12,-16][idx]*amp),('J_shoulder_L.rotateZ',-9-idx),('J_shoulder_R.rotateZ',7+idx),('J_elbow_L.rotateX',-6),('J_elbow_R.rotateX',9)]:
     if attr in attrs:vals[attrs.index(attr)]+=delta*wave
    keys.append((offset+frame-1,vals))
   dest.append(dict(key=name,start=offset,total=n,at=h));offset+=n+4
  c.cutKey(c.ls(type='joint'),clear=True)
  for t,vals in keys:
   for attr,val in zip(attrs,vals):c.setKeyframe(attr,t=t,v=val,itt='linear',ott='linear')
  c.playbackOptions(min=1,max=offset-4,ast=1,aet=offset-4);c.currentTime(1)
  file=(folder/(unit+'.ma')).as_posix();c.file(rename=file);c.file(save=True,type='mayaAscii',force=True)
  def sample():
   p=[]
   for t,_ in keys:
    c.currentTime(t);p.append(c.xform('J_pelvis',q=True,ws=True,t=True))
   return np.array(p)
  orig=sample();c.file(file,o=True,f=True,executeScriptNodes=False);check=sample()
  assert np.max(abs(orig-check))<.001
  c.select('J_root',r=True)
  mel.eval('FBXResetExport;FBXExportInAscii -v false;FBXExportBakeComplexAnimation -v false;FBXExportConstraints -v false;FBXExport -f "'+(folder/(unit+'.fbx')).as_posix()+'" -s;')
  c.file(new=True,f=True);c.currentUnit(time='ntscf');c.file(str(folder/(unit+'.fbx')),i=True,type='FBX',prompt=False)
  q=sample();assert np.isfinite(q).all() and np.max(abs(q-check))<.002
  a=0
  for record in dest:
   b=a+record['total']+1;pts=q[a:b];assert np.ptp(pts[:,2])>20
   wr.writerow([record['key'],record['start'],record['total'],record['at'],pts[:,1].max(),pts[-1,2],np.max(abs(pts-check[a:b]))]);a=b
  print('OK',unit,len(attrs),flush=True);f.flush()
st.uninitialize()
