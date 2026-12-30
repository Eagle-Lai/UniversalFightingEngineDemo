from pathlib import Path as P
import json,re,sys,csv
D=P(__file__).parent
T=P(sys.argv[1])
t=json.loads((T/'tabs.json').read_text(encoding='utf8'))
pdf=re.sub(r'\s','',(T/'pdf.txt').read_text(encoding='utf8'))
rows=[];routes=[];maps=[];boards=[];pairs=[]
num=lambda s:list(map(int,re.findall(r'\d+',s)))
for n in range(6):
 b=12+14*n
 who=t[7][n+1][0]
 unit=next((D.parent/'Rigging').glob('%02d_*'%(6+n))).name
 specs={};start=len(rows)
 for line in t[b+1][1:]:
  specs[line[0][:2]]=[x.replace('\n',' ') for x in line[1:]]
 def add(id,name,src,total,at=[],input='',kind='',body='',follow='',landing=''):
  st=id[0] if id[0] in 'AB' else '*'
  win=specs.get(id,[])
  if follow not in ('','—') and not win:
   win=[('放' if '放' in follow else '末段中')+' %d–%d'%(at[-1]+2,min(at[-1]+5,total-1))]
  key=unit+'_'+id
  rows.append(dict(unit=unit,who=who,id=id,name=name,stance=st,src=src,key=key,total=total,at=at,input=input,kind=kind,body=body,follow=follow,window=' / '.join(win),landing=landing,equipment=t[129+n][3][1],source='待制作',readback='未测',play='未测',visual='未验收'))
  for k in 'AB':
   if st in (k,'*'):maps.append([who,k,t[b+12][15 if k=='B' else 16][1],id,key,total])
 for i in (8,9,11,12,13):
  for j,(id,name,inp,timing,k,block,body,follow) in enumerate(t[b+i][1:],1):
   hits,total=timing.split('/')
   at=num(hits)
   if '×' in hits and id in ('83','85'):
    at={'83':[7,13,21,32],'85':[6,13,20,28]}[id];body+='（后三击帧为制作拟定）'
   elif '×' in hits:
    fin=next(x for x in t[b+4] if x[0]==name)
    at=num(fin[1]);assert len(at)==num(hits)[1]
   add(id,name,f'T{b+i}.{j}',int(total),at,inp,k,body,follow)
 for j,(parent,name,dmg,br,desc,land) in enumerate(t[b+10][1:],1):
  id=parent[:2];hit,total=num(dmg);src=f'T{b+10}.{j}'
  add('C'+id,name,src,total,[hit],parent,'确认',desc,'',land)
  add('E'+id,br.split('/')[0].strip(),src,num(br)[0],[],parent,'拆投','解除'+parent)
  pairs.append([unit,'C'+id,name,total,hit,land,'待制作'])
 for st in 'AB':
  a,l=num(t[7][n+1][5])
  for j,(name,count) in enumerate(zip('待机 呼吸 前进 后退 下蹲 起跳 落地 垂直跳 前跳 后跳 下落 前落'.split(),[132,144-a-l,48,48,32,a,l,60,58,56,50,50])):
   add(st+'S%02d'%j,name,'T105.3',count,kind='基础·时长分配')
 for j,(name,count) in enumerate(zip('站防 蹲防 站挡 蹲挡 头轻 头重 胸轻 胸重 腹轻 腹重 腿伤 蹲伤 浮空 后飞 翻转 弹地 弹墙 空中受击 仰倒 俯倒 仰卧 俯卧 仰起 俯起'.split(),[72,72,18,20,19,31,21,35,22,37,26,27,48,44,50,38,40,30,55,57,80,80,72,75])):
  add('S%02d'%j,name,'T105.4',count,kind='基础·时长分配')
 for j,(r,desc) in enumerate(zip(t[b+5][1:],t[b+6][1:]),1):
  routes.append([unit,j,*r,*desc[1:]])
 for j in [2,3]:
  for f,desc in zip(*t[b+j]):boards.append([unit,b+j,f,desc])
 rr=rows[start:]
 print(unit,len(rr),sum(x['total'] for x in rr),sum(x[-1] for x in maps if x[0]==who),sum(x['total'] for x in rr[-24:]),sum(x['total'] for x in rr[-48:-36]),sum(x['name'] in pdf for x in rr[:114]))
assert len(set(r['key'] for r in rows))==972 and len(maps)==1584
for k,data in [('映射',[['角色','架势','架势名','编号','资源','逻辑帧']]+maps),('分镜',[['角色','表','时点','姿态']]+boards),('路线',[['角色','序号']+t[17][0]+t[18][0][1:]]+routes),('受投',[['施投','确认','招名','帧数','落地伤害帧','落点','进度']]+pairs),('清单',[list(rows[0])]+[list(r.values()) for r in rows])]:
 with (D/(k+'.csv')).open('w',newline='',encoding='utf-8-sig') as f:csv.writer(f).writerows(data)
(D/'catalog.json').write_text(json.dumps(rows,ensure_ascii=False,indent=1),encoding='utf8')

