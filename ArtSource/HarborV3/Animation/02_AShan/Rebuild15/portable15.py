from pathlib import Path
import sys,os,json,hashlib,re,zipfile
d=Path(__file__).resolve().parent
target=d/'Before'/'Portability15'
target.mkdir(exist_ok=True)
with zipfile.ZipFile(d/'AShan_Rebuild15_Maya.zip') as z:
 report=json.loads(z.read('SHA256.json'))
 for f,h in report.items():
  p=(target/f).resolve()
  assert target in p.parents
  buf=z.read(f);assert hashlib.sha256(buf).hexdigest()==h
  p.parent.mkdir(parents=True,exist_ok=True)
  if p.exists():assert hashlib.sha256(p.read_bytes()).hexdigest()==h
  else:p.write_bytes(buf)
with zipfile.ZipFile(d/'AShan_Rebuild15_Review.zip')as z:
 page=z.read('AShan15/UnityReview.html').decode('utf-8')
 links=set(re.findall('(?:poster|src|href)="([^"]+)"',page))
 assert all(('AShan15/'+f) in z.namelist()for f in links)
print("HTML links",len(links),flush=True)
folder=target/'02_AShan'
os.chdir(folder)
import maya.standalone as st
st.initialize()
import maya.cmds as c
c.workspace(dir=str(folder));c.evaluationManager(mode='off')
data={}
for f in ['02_AShan.ma','Rig.ma','Motion.ma','Review15.ma']:
 c.file(str(folder/f),open=True,force=True,prompt=False,executeScriptNodes=False)
 bones=c.ls('J_*',type='joint');solvers=c.ls('Solver_*',type='joint');skins=c.ls(type='skinCluster')
 tex=[c.getAttr(t+'.fileTextureName')for t in c.ls(type='file')]
 distinct=[str(x)for x in set(tex)if x];missing=[x for x in distinct if not (folder/x).is_file()or Path(x).is_absolute()]
 n=c.keyframe('J_*',query=True,keyframeCount=True) if bones else 0
 data[f]={'exportBones':len(bones),'solverJoints':len(solvers),'skins':len(skins),'keys':n,'textures':len(distinct),'unresolved':missing}
 print('CHECK',f,data[f],flush=True)
 assert not missing
 if f!='02_AShan.ma':assert len(bones)==83 and len(skins)==68
 if f=='Rig.ma':assert len(solvers)==12
 if f in ['Motion.ma','Review15.ma']:assert not solvers
 if f=='Motion.ma':assert n>100000
 if f=='Review15.ma':assert n>=121
(d/'PortableCheck.json').write_text(json.dumps(data,indent=1),encoding='utf8')
st.uninitialize()
