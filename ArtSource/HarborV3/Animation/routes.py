import csv,re,json
from pathlib import Path
D=Path(__file__).resolve().parent
routes=[]
for row in list(csv.reader((D/'路线.csv').open(encoding='utf-8-sig')))[1:]:
 unit,j,label,seq,*_=row
 ids=seq.split('→');windows=[int(a) for a in re.findall(r'(\d+)[–-]\d+',row[-1])]
 assert len(ids)==len(windows)+1,row
 routes.append(dict(title=label,unit=unit,ids=ids,cut=windows))
Path('Assets/New_Model/HarborV3/Animation/Routes.txt').write_text(json.dumps(dict(routes=routes),ensure_ascii=False),encoding='utf8')

