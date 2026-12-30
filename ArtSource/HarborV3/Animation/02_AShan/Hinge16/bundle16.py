from skin import *
from pathlib import Path
from zipfile import ZipFile,ZIP_DEFLATED
import hashlib
root=D.parents[4];stage=root/'Assets/New_Model/HarborV3/02_AShan'
def pack(which,items):
 dst=D/f'AShan_Hinge16_{which}.zip'
 report={}
 with ZipFile(dst,'w',ZIP_DEFLATED,compresslevel=4) as f:
  for k,p in items:
   buf=p.read_bytes()
   if k.endswith('bake.py'):buf=buf.replace(b";base=D.parents[2]/'Rigging'/D.parent.name",b"")
   if k.endswith('stress08.py'):buf=buf.replace(b'Stress14.ma',b'Review16.ma')
   if k.endswith('.ma'):
    for src in [D,D.parents[2]/'Characters/02_AShan',base]:
     buf=buf.replace(src.as_posix().encode()+b'/',b'')
    assert b'UniversalFightingEngineDemo/ArtSource' not in buf
   if k.endswith('.mp4') or k.endswith('.jpg') or k.endswith('.png'):f.writestr(k,buf,compress_type=0)
   else:f.writestr(k,buf)
   report[k]=hashlib.sha256(buf).hexdigest()
  f.writestr('SHA256.json',json.dumps(report,ensure_ascii=False,indent=1))
 with ZipFile(dst) as f:
  assert len(report)+1==len(f.namelist())
  for k,h in report.items():assert hashlib.sha256(f.read(k)).hexdigest()==h
 print(which,len(report),dst.stat().st_size,flush=True)
assets=[stage.with_suffix('.meta')]+[f for f in stage.rglob('*') if f.is_file()]
assert not any(x.suffix in ('.zip','.exe','.dll')for x in assets)
pack('Unity',[(x.relative_to(root).as_posix(),x)for x in assets]+[('使用说明.md',D/'JointNotes.md')])
sources='02_AShan.ma 02_AShan.fbx Rig.ma Skin.fbx Motion.ma Motion.fbx Review16.ma Stress08.fbx skeleton.json weights.json keys.npz StressKeys08.npz sculpt.npy Support14.csv clips.json Slots.json 清单.csv 映射.csv UFE.csv JointNotes.md Controls.json control16.py bake.py sample.py stress08.py neutral14.py'.split()
sources+=[p.name for p in D.glob('02_AShan_*.png')]
pack('Maya',[('02_AShan/'+s,D/s)for s in sources])
checks='JointNotes.md Preview16.jpg Review16.mp4 AxisCompare.jpg AxisDeep.jpg Axis197.csv Axis7036.csv Axes.json UnityBetween.csv LimbLengths.csv LimbLengths.json Controls.json StressProbes.csv SurfaceReadback.json readback.json JointQA.csv JointFinal.csv Extra14.csv UnityFull.csv MayaSubframes.csv AxisSamples.npz LimbSurface.csv UnityClipsSelf.csv UnityStressSelf.csv MayaClipsSelf.csv MayaStressSelf.csv UnityStress.csv StressTest.csv PlaySummary.json UnityReview.html UnityReview.mp4 UnityJoints.jpg UnityAction.jpg UnityBend.jpg Poster16.jpg All197.mp4 Chapters.csv Detail16.jpg Lens16.jpg AllChecks.json'.split()
checks+=[p.relative_to(D).as_posix() for p in (D/'JointPlay').glob('*') if p.suffix in ['.csv','.jpg']]
checks+=[p.relative_to(D).as_posix() for p in (D/'ReviewShots').glob('*.jpg')]
pack('Review',[('AShan16/'+s,D/s) for s in checks])

