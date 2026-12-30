from skin import *
import hashlib, zipfile
root=D.parents[3]
stage=root/'Assets/New_Model/HarborV3/02_AShan'
def write(label,files):
 path=D/('AShan_Joint10_'+label+'.zip')
 hashes={}
 with zipfile.ZipFile(path,'w',zipfile.ZIP_DEFLATED,compresslevel=5) as archive:
  for name,p in files:
   raw=p.read_bytes()
   hashes[name]=hashlib.sha256(raw).hexdigest()
   archive.writestr(name,raw)
  archive.writestr('SHA256.json',json.dumps(hashes,indent=1,ensure_ascii=False))
 with zipfile.ZipFile(path) as archive:
  for key,h in hashes.items():assert hashlib.sha256(archive.read(key)).hexdigest()==h
 print(label,len(hashes),path.stat().st_size)
files=[stage.with_suffix('.meta')]+[f for f in stage.rglob('*') if f.is_file()]
assert not any(f.suffix in ['.exe','.dll','.zip'] for f in files)
write('Unity',[(f.relative_to(root).as_posix(),f) for f in files]+[('使用说明.md',D/'JointNotes.md')])
files=['02_AShan.ma','02_AShan.fbx','Rig.ma','Motion.ma','Skin.fbx','Motion.fbx','Stress08.fbx','clips.json','Slots.json','UFE.csv','映射.csv','清单.csv','readback.json','JointQA.csv','JointFinal.csv','UnityFull.csv','StressFinal.csv','GroundReview.csv','Subframes.csv','UnityStress.csv','PlaySummary.json','JointReview.mp4','UnityReview.mp4','JointNotes.md']+[p.name for pat in ['02_AShan_*.png','Review_*.jpg','Unity*.jpg'] for p in D.glob(pat)]
write('Maya',[('02_AShan/'+f,D/f) for f in files])

