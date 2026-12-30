from pathlib import Path
import csv,html,re
from PIL import Image,ImageDraw,ImageFont
def read(name):return list(csv.reader(open(name,encoding='utf-8-sig')))
s="""<!doctype html><html lang="zh"><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1"><title>阿闪 × 缆山 | 主工程实战</title>
<style>body{max-width:1280px;margin:2em auto;padding:0 3%;background:#111c29;color:#e7eef5;font:16px/1.75 Microsoft YaHei,sans-serif}a,b{color:#82ead4}main{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,455px),1fr));gap:16px}figure{margin:0;background:#203144;border-radius:12px;overflow:hidden}figcaption{padding:10px 16px}img{width:100%;display:block}h1{font-size:29px}small{color:#abc7de}section{border-top:1px solid #486071;margin-top:24px}nav{display:flex;flex-wrap:wrap;gap:18px}</style>
<nav><a href="index.html">← 逐帧复查</a><a href="UFE197.csv">197 段接入清单</a><a href="FinalBake.csv">运行时动画回读</a><a href="README.md">实施说明</a></nav>
<h1>阿闪 × 缆山　/　主工程 UFE 对战</h1>
<p>主菜单进入双人横版对战，P1 为阿闪的 3D 预制体。测试脚本向 HarborFighter 输入方向和按键，UFE 判断可否出招、连段、受击和扣血。CPU 局未摆位。截图为游戏相机输出，体力和连击数来自引擎事件。</p>
<section><h2>CPU 对战　·　五连击</h2>
<p>先以站立 1 起手，命中后按 2，再按前 1，接 236 + 4，最后在派生窗口按 1。方向以角色面向为准。<a href="Close/events.csv">逐帧事件</a></p>"""
def card(path,text):
 assert Path(path).exists()
 return f'<figure><a href="{path}"><img loading=lazy src="{path}"></a><figcaption>{text}</figcaption></figure>'
def shots(d,ids):
 global s
 events=[x for x in read(d+'/events.csv') if x[1].startswith('hitP')]
 s+='<main>'
 for i in ids:
  x=events[i];tag='阿闪命中' if x[1].startswith('hitP1') else '阿闪受击'
  name=x[1].partition('_')[2] or '飞行道具'
  s+=card(f'{d}/hit{i}.jpg',f'<b>{tag} · {name}</b>　F{x[0]}　｜　体力 {x[2]} / {x[3]}'+('　｜　连击 '+x[4] if tag=='阿闪命中' else ''))
 s+='</main>'
shots('Close',[2,3,4,5,6,7])
s+='</section><section><h2>远程、低段、切换架势与受投</h2><p>远程局由脚本输入快光。训练局使用指定站距。B 架势第 5 招追袖在该次测试中落空，连击数停在 4。训练模式存在体力下限与自动回复。</p>'
for d,title,ids in [('VsCPU','CPU 远程局',[0,4]),('ChainLow','低段接慢光',[0,1,2]),('ChainB2','B 架势连击',[0,1,2,3]),('ThrowB','穿云接搭肩急停',[0]),('Victim','阿闪受投',[0])]:
 s+=f'<h3>{title}　<a href="{d}/events.csv">事件记录</a></h3>';shots(d,ids)
s+='</section><section><h2>121 个主动动作及派生的单项测试</h2><p>对战场景内直接调用 CastMove，包含移动、投技确认和拆投。105 个造成伤害或发起投技的动作在至少一个测试条件下记录到命中。其余 16 个没有独立的攻击判定。此项不检查每个招式的手动输入。</p><nav>'
for d,label in [('AllMoves','全量测试'),('CheckRange','不同距离'),('Air','不同高度'),('Reach','冲刺距离'),('Jump','起跳对手'),('SwitchA','回到 A 架势'),('StanceB','转入 B 架势'),('FinalChain','五连击复测')]:
 s+=f'<a href="{d}/events.csv">{label}</a>'
s+='</nav><p>UFE 相机截图　·　选取攻击判定触发后的画面</p><main>'
for f in sorted(Path('AllMoves').glob('*.jpg')):
 s+=card(f.as_posix(),f.stem.split('_')[0]+'　·　命中截图 '+f.stem.split('_')[1])
Path('Battle.html').write_text(s+'</main></section></html>',encoding='utf8')
im=Image.new('RGB',(1200,1140),'#101c2e');dr=ImageDraw.Draw(im);font=ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',21)
for j,x in enumerate([x for x in read('Close/events.csv') if x[1].startswith('hitP')][2:8]):
 u=j%2*600;v=j//2*380
 im.paste(Image.open('Close/hit%d.jpg'%(2+j)).resize((600,337)),(u,v+43))
 dr.text((u+15,v+5),f'F{x[0]}   '+('阿闪受击' if j==0 else f'{j} 连击')+'   '+x[1].split('_')[1]+'   ｜   '+x[2]+' / '+x[3],font=font,fill='#91edda')
im.save('Combo.jpg',quality=94)
for name in ['Battle.html','index.html','Deep.html']:
 for url in re.findall(r'(?:src|href)="([^"]+)"',Path(name).read_text(encoding='utf8')):
  if not Path(url).exists():print('missing',url)

