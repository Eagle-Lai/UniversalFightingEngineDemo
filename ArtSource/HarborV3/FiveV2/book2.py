from parts import *
import re,csv
T=json.loads((W/'source.json').read_text('utf8'))['tables'];A=pathlib.Path('Assets/New_Model/HarborV3')
def numbers(s):return list(map(int,re.findall(r'\d+',s)))
book={i:[] for i in range(12)};throws={};pairs={};cases=[]
for f in A.rglob('*.fbx.meta'):
 for v,k in re.findall(r'name: (\d\d)_\w+_(V\d\dC\d\d)\s',f.read_text(encoding='utf-8-sig')):
  assert (int(v),k) not in pairs
  pairs[int(v),k]=f.as_posix()
assert len(pairs)==196,len(pairs)
for f in [*list((A/'Animation').glob('??_*.json')),A/'02_AShan/Moves02/clips.json']:
 for r in json.loads(f.read_text(encoding='utf-8-sig'))['rows']:
  if re.fullmatch(r'C\d\d',r['id']):throws[int(r['key'][:2]),r['id']]=r
for i,n in roles.items():
 j=i*21;rows=book[i]
 def new(code,name,N,kind,at=[],**more):
  rows.append(dict(id=code,name=name,total=N,kind=kind,at=at,**more))
 for r in T[j+23][1:]:
  for u,k in enumerate(r[0].split(' / ')):new(k,r[1],int(r[2]),'基础',body=r[3+u])
 for m in T[j+24][1:]:
  for z,(text,N) in enumerate(re.findall(r'(\D+?)(\d+)',m[1])):new('S%02d'%(numbers(m[0])[0]+z),text.strip(),int(N),'基础',body=m[2])
 multi={m[0].split()[0]:m for m in T[j+17][1:]}
 for a in range(10,15):
  for m in T[j+a][1:]:
   k,name,ip,time,kind,block,act,follow=m
   at=numbers(time);N=at.pop();raw=numbers(kind)
   if k in multi:
    u=multi[k];damage=numbers(u[2])
    if '×' in time:
     assert at==[numbers(u[1])[0],len(damage)]
     at=numbers(u[1])
    assert numbers(u[1])==at and len(damage)==len(at) and sum(damage)==raw[0] and N==int(u[3]),(k,u,m)
   else:damage=raw
   new(k,name,N,kind,at,body=act,input=ip,block=block,follow=follow,damage=damage)
 for m in T[j+9][1:]:
  hit,N,damage=numbers(m[3]);k=m[2][:3]
  new(k,m[2].splitlines()[0][4:],N,'确认',[hit],body=m[2].splitlines()[1],landing=m[5],damage=[damage],distance=float(m[1]))
  throws[i,k]=rows[-1];new(m[4][:3],m[4].splitlines()[0][4:],numbers(m[4].splitlines()[-1])[0],'拆投',body=m[4])
 for u,v in zip(T[j+20][1:],T[j+21][1:]):
  for direction in ['左','右']:
   for location in ['中场','角落']:cases.append([i,*u,*v[1:],direction,location,'未测'])
 assert len(rows)==162
for u,v in zip(T[62][1:],T[63][1:]):
 for direction in ['左','右']:
  for location in ['中场','角落']:cases.append([2,*u,*v[1:],direction,location,'未测'])
assert len(throws)==48 and len(cases)==144,(len(throws),len(cases))
for v in book:
 for (i,k),r in sorted(throws.items()):
  key='V%02d'%i+k
  if (v,key) in pairs:continue
  book[v].append(dict(id=key,name='受投 · '+r['name'],total=r['total'],at=r['at'],kind='受投',landing=r['landing'],body=r['body']))
 start=1
 for m in book[v]:
  m['start']=start;start+=m['total']+1
 assert len(set(r['id'] for r in book[v]))==(210 if v in roles else 20)
def write(name,rows):
 with (W/name).open('x',encoding='utf-8-sig',newline='') as f:csv.writer(f).writerows(rows)
write('routes.csv',[['角色',*T[20][0],*T[21][0][1:],'方向','位置','实测'],*cases])
write('pairs.csv',[['受方','攻方','编号','扣血帧','时长','旧导入配置','方向','实测']]+[[v,i,'V%02d'%i+k,r['at'][0],r['total'],pairs.get((v,'V%02d'%i+k),''),s,'未测'] for v in book for (i,k),r in sorted(throws.items()) for s in ['左','右']])
write('ledger.csv',[['角色','编号','名称','起始','时长','时点','类型','逐击伤害','输入','防差','表演','派生','落点']]+[[i,*[r.get(k,'') for k in 'id name start total at kind damage input block body follow landing'.split()]] for i in book for r in book[i]])
with (W/'book.json').open('x',encoding='utf8') as f:json.dump(book,f,ensure_ascii=False,indent=1)
print(len(pairs),len(cases),sum(map(len,book.values())))

