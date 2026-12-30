from ledger22 import *
from PIL import Image, ImageDraw
from html import escape
def pic(log,tag):
 folder,number=log[0].split('/')
 match=list(Path(folder).glob(number+'_'+tag+'*.jpg'))
 return match[0].as_posix() if match else ''
def photo(src,caption):
 if not src:return ''
 return f'<figure><a href="{src}"><img src="{src}"></a><figcaption>{caption}</figcaption></figure>'
s=['''<!doctype html><html lang=zh><meta charset=utf-8><title>阿闪 · UFE 按键实测</title>
<style>body{max-width:1240px;margin:32px auto;background:#111b27;color:#eff8fb;font:16px/1.6 Microsoft YaHei} a{color:#82ebd1} section{display:grid;grid-template-columns:repeat(auto-fit,minmax(235px,1fr));gap:9px}figure{margin:0}img{width:100%}td,th{padding:5px 10px;text-align:left;border-bottom:1px solid #393f4d}table{border-collapse:collapse;width:100%}tr:hover{background:#25384b}td:nth-child(2){color:#fcce78}h2{color:#82ebd1}input{padding:10px}figcaption{font-size:13px}</style>
<a href=index.html>← 197 段动作</a>　<a href=Deep.html>极限屈膝</a>　<a href=Commands.csv>按键记录</a>
<h1>阿闪　/　主工程 UFE 按键实测</h1>
<p>Windows 定向按键 → Unity Game 视图 → Input.GetKey → MobileHome → UFE。训练局在每项测试前设定站距、补满量表。移动、派生、反击、投技均经由游戏输入。击中时记录 UFE 帧、动作名及连击数。查看原始记录可点击下表的场次编号。每项取成功样本，站距和时机改变时仍会落空。</p>
<p>方向 WASD，以当时的左右朝向为准。攻击 T Y U G H J，合键 F。下划线表示松开。练习对手 I 起跳、K 下蹲、L 踢、O 投、P 后退防御。</p>''']
s.append('<h2>普通 CPU 对战</h2><p>阿闪对缆山，未设置站距、血量或量表。<a href="Duel2/events.csv">A 架势实录</a>　<a href="FinalDuelB/events.csv">B 架势实录</a>。下图按第一套 B 架势五击的命中次序排列，抓图与命中事件可能相差一帧。</p><section>')
for i,x in enumerate([214,235,259,281,299]):
 s.append(photo(next(Path('FinalDuelB').glob(f'hit_{i+1}_*.jpg')).as_posix(),f'第 {i+1} 击　F{x}'))
s.append('</section><p>缆山在 F534 和 F625 以投技反击。阿闪在 F449、773、892 再次完成第五击。B 架势终局血量 635 对 0。</p><section>')
for file in ['FinalDuelB/hit_11_535.jpg','FinalDuelB/hit_12_626.jpg','FinalDuelB/round_893.jpg','Duel2/round_838.jpg']:s.append(photo(file,file))
s.append('</section>')
s.append('<h2>最终训练局　/　B 架势接 83</h2><p><a href="FinalKeys1/trace.csv">第 18 组</a>在 F3188 完成第五击。83 三拳分别在 F3211、F3226 和 F3241 命中，连击数达到 8。</p><section>')
for i,f in enumerate(sorted(Path('FinalKeys1').glob('18_83_*.jpg'))):s.append(photo(f.as_posix(),f'第 {6+i} 击'))
s.append('</section><p>以下为调试期间的两套五连击。</p>')
for k in ['A01-A02-23-38-70','B01-B02-23-B38-70']:
 log=('Link2/'+('0' if k.startswith('A') else '2'),)
 s+=['<h2>'+k+'</h2><section>']
 for tag in k.split('-'):s.append(photo(pic(log,tag+'_'),tag))
 s.append('</section>')
data=list(csv.reader(open('Pressure/trace.csv')))
events=[r for r in data if r[3].startswith('block_')]
shots=[r for _,rs in itertools.groupby(data,key=lambda r:r[0]) if (r:=next((x for x in rs if x[5] and x[1]!='19'),None))]
s.append('<h2>连续飞行道具测试</h2><p>对手持续按 P 后退防御。四种指令交替输入 12 次，启动 %d 次。发招记录为 %s。记录到 %d 次防御事件。<a href="Pressure/trace.csv">查看逐帧数据</a></p><section>'%(len(shots),'、'.join(x[1]+' / F'+x[2] for x in shots),len(events)))
for x in events:s.append(photo('Pressure/block_'+x[2]+'.jpg','防御 F'+x[2]))
s.append('</section><h2>六人专属受投　%d / 24</h2><section>'%len(throw))
sheet=Image.new('RGB',(1200,6*195),'#15212e')
for i,(k,v) in enumerate(sorted(throw.items())):
 src=pic(v,k[-3:]);s.append(photo(src,k))
 if src:
  x=i%4*300;y=i//4*195;sheet.paste(Image.open(src).resize((300,169)),(x,y));ImageDraw.Draw(sheet).text((x+5,y+170),k,fill='#ffee95')
sheet.save('Pairs24.jpg',quality=94)
s.append('</section><h2>按键和衔接明细</h2><input placeholder="筛选编号或状态" oninput="document.querySelectorAll(\'tbody tr\').forEach(x=>x.hidden=!x.innerText.toLowerCase().includes(this.value.toLowerCase()))">')
for file in ['Long172','Links87','Input121','Pairs24']:
 rows=list(csv.reader(open(file+'.csv',encoding='utf-8-sig')))
 s.append('<h3><a href="'+file+'.csv">'+file+'</a></h3><table><thead><tr>'+''.join('<th>'+x+'</th>'for x in rows[0])+'</tr></thead><tbody>')
 for row in rows[1:]:
  if row[2]:row[2]='<a href="'+row[2].split('/')[0]+'/trace.csv">'+row[2]+'</a>'
  s.append('<tr>'+''.join('<td>'+cell+'</td>'for cell in row)+'</tr>')
 s.append('</tbody></table>')
Path('Battle.html').write_text(''.join(s),encoding='utf-8')
