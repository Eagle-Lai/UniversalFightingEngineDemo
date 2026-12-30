from parts import *
import re
root=W/'ImportV2';root.mkdir()
book=json.loads((W/'book.json').read_text('utf8'));doc=json.loads((W/'source.json').read_text('utf8'));txt=doc['notes'][0].splitlines()
for k,rows in book.items():
 i=int(k);unit=f'{i:02d}_'+roles[i] if i in roles else next((W/'Compatible01').glob(k.zfill(2)+'_*.json')).stem
 data=dict(unit=unit,rows=rows)
 if i in roles:
  cn,actor,A,B,gauge,hp,fw,bw,jump,gravity,forward,back,takeoff,land,air,friction=txt[13*i].split()
  data.update(name=cn,characterName=actor.replace('_',' '),stanceA=A,stanceB=B,gauge=gauge,hp=int(hp),forward=float(fw),back=float(bw),jump=int(jump),weight=int(gravity),jumpForward=int(forward),jumpBack=int(back),takeoff=int(takeoff),land=int(land),air=int(air),executionTiming=float(friction),notes=[txt[13*i+j] for j in [2,9]],branches=doc['tables'][8+21*i],checks=doc['tables'][22+21*i])
  assert rows==json.loads((W/'UnityMotion03'/(roles[i]+'.json')).read_text('utf8'))['rows']
 else:
  assert [r['id'] for r in rows]==[v[0] for v in json.loads((W/'Compatible01'/(unit+'.json')).read_text('utf8'))['clips']]
 for r in rows:
  r['key']=unit+'_'+r['id'];r['first']=r['at'][0] if r['at'] else 0
  r['raw']=sum(r.get('damage',[]))
  r['links']=re.findall(r'(?:[AB])?\d\d',r.get('follow','').split('\n')[0])
  assert all(t in {m['id'] for m in rows} for t in r['links']),(r['id'],r['links'])
  win=re.search(r'(\d+)～(\d+)',r.get('follow',''))
  if win:r.update(lo=int(win[1]),hi=int(win[2]))
  assert all(0<f<=r['total'] for f in r['at'])
 (root/(unit+'.json')).write_text(json.dumps(data,ensure_ascii=False,indent=1),encoding='utf8')
 print(unit,len(rows),sum(len(r['links']) for r in rows))

