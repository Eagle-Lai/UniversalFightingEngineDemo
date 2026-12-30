from pathlib import Path
import sys,json,csv,collections,re,shutil,hashlib
import numpy as np
W=Path(sys.argv[1]);T=W.parent;A=Path('ArtSource/HarborV3/Animation');U=Path('Assets/New_Model/HarborV3/Animation')
Q=A/'QA'/'分镜复验';Q.mkdir(exist_ok=True)
def read(p):return p.read_text(encoding='utf-8-sig')
def table(fn):return list(csv.DictReader(read(W/fn).splitlines()))
def save(name,head,data):
 with (Q/(name+'.csv')).open('w',encoding='utf-8-sig',newline='') as f:
  c=csv.writer(f);c.writerow(head.split());c.writerows(data)
z=table('meter.csv');links=table('links.csv')
assert len(links)==8472 and all(x['expected']==x['accepted'] and x['wrongId']=='False' for x in links)
assert len(z)==2130 and all(abs(float(x['damage'])-float(x['base'])*(1-.05*(int(x['hit'])-1)))<.0001 for x in z)
rt=[]
for r in csv.DictReader(read(A/'路线.csv').splitlines(True)):
 for side in '01':
  xs=[x for x in z if x['side']==side and x['route']==r['练习目的'] and x['clip'].startswith(r['角色'])]
  hp=round(sum(float(x['damage']) for x in xs),3)
  assert abs(hp-float(r['估伤']))<.01 and len(xs)==int(r['击数'])
  rt.append([r['角色'],r['练习目的'],side,len(xs),r['估伤'],hp,r['按顺序输入的招式编号']])
save('路线扣血','角色 路线 方向 击数 设计估伤 引擎扣减 组合',rt)
for src,dest in [('links','取消边界'),('cross','新旧互投探测'),('meter','逐击扣血'),('duel5/boards','双向分镜'),('duel5/pairs','投技配对'),('duel5/states','状态绑定'),('duel5/quarter','四分之一帧'),('live/boards','主工程分镜'),('live/play','主工程采样')]:
 shutil.copy2(W/(src+'.csv'),Q/(dest+'.csv'))
states=read(W/'duel5/states.csv').splitlines()
assert len(states)==1116 and all(x.split(',')[0]==x.split(',')[3] for x in states)
boards=table('duel5/boards.csv')
assert len(boards)==96
print('boards',sum(x['action']==y['clip'] and x['key']==y['key'] and x['side']==y['side'] for x,y in zip(boards,table('live/boards.csv'))))
pairs=table('duel5/pairs.csv');print(len(pairs),max(abs(float(x['floorCM'])) for x in pairs),max(min(float(x['palmLcm']),float(x['palmRcm'])) for x in pairs))
catalog={r['key']:r for file in A.glob('*/clips.json') for r in json.loads(read(file))['rows']}
baseline=table('east/play.csv')+table('west/play.csv')
allrows=[r for r in baseline if r['key'][:2] not in ('10','11') and r['key']!='06_LanShan_B06']+table('blue4/play.csv')+table('red4/play.csv')+table('boot/play.csv')
by=collections.defaultdict(list)
for x in allrows:by[x['key']].append(x)
assert len(by)==1116 and all(len(by[k])==4*r['total']+2 for k,r in catalog.items())
live={(x['key'],x['side'],x['frame']):x for x in table('live/play.csv')}
out=[]
for k,r in catalog.items():
 y=by[k];worst=min(y,key=lambda a:float(a['minY']))
 diff=[abs(float(x[col])-float(live[x['key'],x['side'],x['frame']][col]))*100 for x in y if (x['key'],x['side'],x['frame']) in live for col in list(x)[3:-1]]
 out.append([k,r['name'],r['total'],len(y),worst['frame'],round(100*float(worst['minY']),4),round(max(diff),6)])
save('逐招复测','键 动作 帧数 双向样本 最低帧 最低cm 主副本字段最大差cm',out)
print('play',len(allrows),len(live),min(x[-2] for x in out),sorted([(x[-1],x[0]) for x in out],reverse=True)[:4])
surface=[]
for name in ['blue4','red4','s68','s79','boot']:
 trials=int(re.search('Surface samples (\\d+)',read(W/(name+'.log'))).group(1))
 hits=table(name+'/surface.csv')
 surface.append([name,trials,len(hits)])
print(surface)
save('装备探测','批次 单向网格帧 相交记录',surface)
save('资产核对','文件 SHA256 读回最大误差cm',[[str(p),hashlib.sha256(p.read_bytes()).hexdigest(),v['peakCM']] for b in A.glob('*/readback.json') for n,v in json.loads(read(b)).items() for p in [b.parent/n if n.endswith('.ma') else U/(b.parent.name+'.fbx')]])
import html
notes=["脚尖已分开，掌心离对手偏近","两臂合拢，手掌最近距离另见投技表","腰已上提，受投人仍偏直立，横卧角度不足","按 F26 落地，缆山下蹲较深，背部贴地需继续核对","已压肩，双方头肩重叠偏多","双腕位置接近，尚未夹牢前臂","右拳上挑，已上移受方，手臂遮挡胸前触点","胸扣朝前，受方改接后飞反应","伞已收，掌边与伞柄间隙需近看","前臂外拨并按模拟接触点灯，来拳高度未完全对准","托伞朝上，受方已离地，伞尖更接近手腕","伞已回收，受方保持浮空","伞尖向前，后臂展开不足","半伞已张，伞面角度偏高","左脚承重，提膝幅度接近","伞尖已前送，五道雨线汇到伞尖，受方偏直立","肩翼已开，朝下观察的幅度仍偏小","已斜踢，脚背落在受方肩线附近","转髋回踢到上身，身体后倾不足","回撤已完成，双臂剪影未完全展开","上托时双方尚有间隙","横踢已伸直，受方浮空高度仍需调","二次接触位置偏低","翼已收，脚向下，使用后飞过渡，尚未翻转落地","近标已显示，盘心朝向仍需近看","盘已离手并进入低轨","斜升沿前段盘位延续，盘仍低于膝线","浮空与盘轨同屏，实际弹体判定未接入","首点已起，肘距需按受击框复核","短边已连，受方遮挡线段","笔尖已抬，第三点出现","三边闭合，收图后未表现消散过程","肩线压低，轮臂与外套分离","滑进并抬头，未模拟档位消耗","脚跟支撑，后撤手臂与来拳需错开","前臂已停，来拳与轮沿仍有间隙","第一击已压肩，前脚步幅偏短","轮肘反向，受击人抬升幅度不足","两臂交叉，轮毂遮挡腕部","双臂前推，已接后飞，需验证推距","单圈前送，受方护臂接触待核","后手悬停，未重复敲击","屈膝并外转支撑脚，后手位置略低","低扫对准下腿，已取消鼓皮误压","红圈先出，鼓皮单独下陷","双圈有前后层次，第三击叠压不足","手腕交错，鼓圈重叠需斜视复核","整腿蹬出且鼓皮不再受压，受方接后飞反应"]
design=json.loads(read(T/'boards.json'))
assert len(design)==len(notes)==48
names=['缆山','听雨','逐鸥','墨潮','驰轮','双拍']
page="""<!doctype html><html lang=zh-CN><meta charset=utf-8><title>雾港夜赛 · 分镜复验</title>
<style>body{margin:auto;max-width:1400px;background:#edf2f3;color:#193441;font:16px/1.6 'Microsoft YaHei',sans-serif}header,section{padding:15px 24px;background:white;margin:14px 0;border-radius:12px}header{background:#112f40;color:white}header p{color:#c5dfe5}nav{position:sticky;top:0;background:#edf2f3;padding:9px 0}button,a{font:inherit;display:inline-block;background:white;padding:7px 16px;border:0;border-radius:6px;margin:4px;color:#135271;cursor:pointer}button:focus,button:hover{background:#12647b;color:white}h2{margin:6px 0}small{color:#45777a}div{display:grid;grid-template-columns:repeat(3,1fr);gap:6px}img{width:100%;aspect-ratio:1.43;object-fit:contain}p{margin:6px 0}</style>
<header><h1>雾港夜赛　/　48 格分镜复验</h1>
<p>从左至右为设计稿、Unity 侧视、换边斜视。投技使用配对剪辑，其余分镜使用场景中的对练演示。蓝色雨线与图线为预览效果。</p>
<p>主工程与隔离工程完成 96 次分镜配对核对。备注保留动作与原画的区别，未作美术终审通过标记。</p></header>
<nav>"""
for n,label in enumerate(['全部']+names):
 page+=f'<button onclick="for(let x of document.querySelectorAll(\'section\'))x.hidden={n}&&x.dataset.i!={n};window.scrollTo(0,0)">{label}</button>'
page+=f'<a href="{Q.resolve().as_uri()}/">复测文件</a></nav>'
details=[]
for i,(b,note) in enumerate(zip(design,notes)):
 k=b['key'];f=b['f'];n=int(k[:2])-5
 files=[T/'frames'/f'{k}_{f}.png']+[W/'duel5'/f'{k}_{f}_{s}.jpg' for s in range(2)]
 assert all(p.exists() for p in files)
 page+=f'<section data-i="{n}"><small>{i+1:02d} / 48　·　{names[n-1]}　{k.split("_")[-1]}　{b["label"]}</small><h2>{b["goal"]}</h2><div>'+''.join(f'<img loading=lazy src="{p.as_uri()}">' for p in files)+f'</div><p>{note}。</p></section>'
 details.append([k,f,b['goal'],note,boards[i*2]['action']])
save('分镜对照','动作 帧 设计要求 复核备注 对练剪辑',details)
(W/'index.html').write_text(page,encoding='utf8')
