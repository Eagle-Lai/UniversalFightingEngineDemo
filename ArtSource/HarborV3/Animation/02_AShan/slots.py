import zipfile,xml.etree.ElementTree as ET
def read(n,k):
 z=zipfile.ZipFile('Config/Datas/Models/'+n+'/'+k+'.xlsx')
 strings=[''.join(t.itertext()) for t in ET.fromstring(z.read('xl/sharedStrings.xml'))] if 'xl/sharedStrings.xml' in z.namelist() else []
 for row in ET.fromstring(z.read('xl/worksheets/sheet1.xml')).iterfind('.//{*}row'):
  vals=[]
  for c in row:
   v=c.findtext('{*}v') or ''.join(c.itertext())
   vals.append(strings[int(v)] if c.get('t')=='s' else v)
  yield vals

from pathlib import Path
import re,json,csv
D=Path(__file__).resolve().parent
s=Path('Assets/New_Model/HarborV3/Animation/HarborMotion.unity').read_text(encoding='utf8')
m={g+':'+f:k for k,f,g in re.findall(r'key: (\w+)[\s\S]{1,500}?clip: \{fileID: (-?\d+), guid: (\w+)',s)}
assert len(m)==1116
attack={x[0]:x[2] for x in read('MoveInfo','MoveInfo') if len(x)>2}
t=list(read('MoveSetInfo','MoveSetInfo'));base=list(read('MoveSetInfo','SerializedAnimationData'))
rows={r['id']:r for r in json.load(open(D/'clips.json',encoding='utf8'))['rows']}
out=[];reference={}
for n in ['LanShan','TingYu','ZhuOu','MoChao','ChiLun','ShuangPai']:
 for st in 'AB':
  title=n+'_'+st
  moves=next(x[6].split('|')for x in t if x[2]==title)
  slots=[(x[1],m[x[4]].split('_')[-1]) for x in base if x[2]==title and x[4]!='~null']
  assert len(moves)==96 and len(slots)==70
  print(title,len(moves),len(slots))
  for slot,id in slots+[('attack.'+attack[x].split('_')[-1],attack[x].split('_')[-1]) for x in moves]:
   if id=='38' and st=='B':id='B38'
   if n=='LanShan':
    reference[st,slot]=id
    out.append(dict(stance=st,slot=slot,key=rows[id]['key']))
   elif reference.get((st,slot))!=id:print('variant',title,slot,id)
(D/'Slots.json').write_text(json.dumps(dict(slots=out),indent=1),encoding='utf8')
with open(D/'UFE.csv','w',newline='',encoding='utf-8-sig') as f:
 w=csv.writer(f);w.writerow(['架势','UFE位置','阿闪资源键']);w.writerows(x.values() for x in out)

