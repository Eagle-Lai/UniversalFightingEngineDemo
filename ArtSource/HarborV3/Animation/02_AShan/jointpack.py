from pathlib import Path
import zipfile,hashlib,json
D=Path(__file__).resolve().parent
files=['02_AShan.ma','Rig.ma','Motion.ma','Skin.fbx','Motion.fbx','clips.json','Slots.json','UFE.csv','映射.csv','清单.csv','readback.json','JointQA.csv','JointFinal.csv','JointReview.mp4','JointNotes.md']+[p.name for pat in ['02_AShan_*.png','Review_*.jpg'] for p in D.glob(pat)]
data={k:hashlib.sha256((D/k).read_bytes()).hexdigest() for k in files}
with zipfile.ZipFile(D/'AShan_Joint05_Maya.zip','w',zipfile.ZIP_DEFLATED,compresslevel=5) as z:
 for k in files:z.write(D/k,'02_AShan/'+k)
 z.writestr('02_AShan/SHA256.json',json.dumps(data,indent=1,ensure_ascii=False))
with zipfile.ZipFile(D/'AShan_Joint05_Maya.zip') as z:
 for k,sha in data.items():assert hashlib.sha256(z.read('02_AShan/'+k)).hexdigest()==sha
print('verified',len(files))
