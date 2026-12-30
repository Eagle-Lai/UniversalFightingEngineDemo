from skin import *
import hashlib, zipfile
root=D.parents[3]
stage=root/'Assets/New_Model/HarborV3/02_AShan'
def write(label,files):
 path=D/('AShan_Anatomy11_'+label+'.zip')
 hashes={}
 with zipfile.ZipFile(path,'w',zipfile.ZIP_DEFLATED,compresslevel=5) as archive:
  for name,p in files:
   raw=p.read_bytes()
   if name.endswith('.ma'):
    for kind in ('Animation','Characters','Rigging'):
     raw=raw.replace((root/'ArtSource/HarborV3'/kind/'02_AShan').as_posix().encode()+b'/',b'')
    assert b'UniversalFightingEngineDemo/ArtSource' not in raw
   hashes[name]=hashlib.sha256(raw).hexdigest()
   archive.writestr(name,raw)
  archive.writestr('SHA256.json',json.dumps(hashes,indent=1,ensure_ascii=False))
 with zipfile.ZipFile(path) as archive:
  for key,h in hashes.items():assert hashlib.sha256(archive.read(key)).hexdigest()==h
 print(label,len(hashes),path.stat().st_size)
files=[stage.with_suffix('.meta')]+[f for f in stage.rglob('*') if f.is_file()]
assert not any(f.suffix in ['.exe','.dll','.zip'] for f in files)
write('Unity',[(f.relative_to(root).as_posix(),f) for f in files]+[('使用说明.md',D/'JointNotes.md')])
files=['02_AShan.ma','02_AShan.fbx','Rig.ma','Motion.ma','Skin.fbx','Motion.fbx','Stress08.fbx','clips.json','Slots.json','UFE.csv','映射.csv','清单.csv','readback.json','JointQA.csv','JointFinal.csv','UnityFull.csv','StressFinal.csv','GroundReview.csv','Subframes.csv','UnityStress.csv','PlaySummary.json','UnityReview.html','UnityJoints.jpg','UnityAction.jpg','UnityBend.jpg','JointPlay/seams.csv','UnityReview.mp4','JointNotes.md']+[p.name for pat in ['02_AShan_*.png'] for p in D.glob(pat)]
files+=['Anatomy11/'+k for k in 'Neutral.html Neutral.ma Neutral.fbx UnityRest.jpg UpperBody.jpg armCompare.jpg legCompare.jpg handCompare.jpg LeftHand.jpg Guards.jpg Flex.jpg fullCompare.jpg'.split()]
files+=[f'JointPlay/{r["id"]}_{n}.jpg' for r in rows for n in (0,1)]
write('Maya',[('02_AShan/'+f,D/f) for f in files])

