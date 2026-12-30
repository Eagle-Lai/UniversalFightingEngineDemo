from pathlib import Path
from zipfile import ZipFile
import json,csv,sys,re
A=Path('ArtSource/HarborV3/Animation'); T=Path(sys.argv[1])
story=list(csv.reader((A/'分镜.csv').open(encoding='utf-8-sig')))[1:]
z=ZipFile(next(Path('Docs').glob('*动作*V3.zip')))
imgs=[n for n in z.namelist() if re.search('/F0[1-4]_',n)]
assert len(imgs)==len(story)==48
(T/'frames').mkdir(exist_ok=True)
for i,(nm,(unit,table,label,goal)) in enumerate(zip(imgs,story)):
 assert nm.startswith(unit[:2])
 id=['51','C51','35','68','53','73','35','67','35','67','35','68'][i//8*2+i%8//2] if i%8<4 else '87'
 f=int(re.search(r'\d+',label)[0]) if label!='进入肩线' else 12
 key=unit+'_'+id
 (T/'frames'/('%s_%d.png'%(key,f))).write_bytes(z.read(nm))
 story[i]=dict(key=key,f=f,label=label,goal=goal,table=table)
(T/'boards.json').write_text(json.dumps(story,ensure_ascii=False),encoding='utf8')
print(len(story))
