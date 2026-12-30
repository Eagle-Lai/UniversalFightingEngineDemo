from skin18 import *
import re
for r in rows:
 r['bones']=[]
 for f in r['at']:
  t=frame(r['id'],f)
  opts={'Hand':'palm','Foot':'ankle','Calf':'knee','Forearm':'elbow'}
  body=r['body']+r['name']
  choices=['Calf'] if '膝' in body and '肘' not in body else ['Forearm'] if '肘' in body else ['Foot'] if re.search('脚|靴|踢|踹|足|跟|腿|铲|胫',body) else ['Hand','Foot','Calf','Forearm']
  pts={side+k:pos[t,names.index(opts[k]+'_'+side[0].upper()),2] for side in ['left','right'] for k in choices}
  r['bones'].append(max(pts,key=pts.get))
 n=re.match(r'([A-B0-9·]+)中 (\d+)～(\d+)',r['follow'])
 r['links']=n[1].split('·') if n else ['67','68','69'] if r['id']=='41' else []
 r['lo']=int(n[2]) if n else 4;r['hi']=int(n[3]) if n else 9
 r['damage']=int(r['kind'][1:]) if r['kind'][1:].isnumeric() else 0
 r['guard']=int(r['block']) if r['block'].lstrip('+-').isdigit() else -3
print([(r['id'],r['follow']) for r in rows[:107] if not r['links'] and r['follow'] not in ('—','')])
print([(r['id'],r['bones']) for r in rows[:8]])
Path('combat.json').write_text(json.dumps(dict(rows=rows),ensure_ascii=False,indent=1),encoding='utf8')

