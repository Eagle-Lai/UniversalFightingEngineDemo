from pathlib import Path
import csv,re,html
def read(f):return Path(f).read_text(encoding='utf-8-sig')
def save(f,s):Path(f).write_text(s,encoding='utf8')
def rows(f):return list(csv.reader(open(f,encoding='utf-8-sig')))
def page(title,intro):
 return f'''<!doctype html><html lang="zh"><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1"><title>阿闪 | {title}</title>
<style>body{{margin:3vw auto;background:#101b29;color:#edf3fd;width:94%;max-width:1340px;font:16px/1.7 "Microsoft YaHei",sans-serif}}main{{display:grid;gap:18px;grid-template-columns:repeat(auto-fit,minmax(min(100%,530px),1fr))}}a,b{{color:#82ebd6}}figure{{background:#1b2d41;margin:0;border-radius:10px;overflow:hidden}}img{{width:100%;display:block}}figcaption{{padding:12px 18px}}h1{{margin-bottom:0}}</style>
<a href="index.html">← 197 段动作复查</a><h1>{title}</h1><p>{intro}</p>'''
def card(pic,cap):
 assert Path(pic).is_file()
 return f'<figure><a href="{pic}"><img loading="lazy" alt="{html.escape(cap)}" src="{pic}"></a><figcaption>{cap}</figcaption></figure>\n'
s=page('裤腿压缩　/　40 段同帧对照','左侧为 V19，右侧为 V20。圆圈跟踪旧版压缩最严重的同一条边，数字为变形后长度除以绑定姿势长度。下方另列双腿全段最低值，极值可能移到别处。为避免遮挡，单独显示对应裤腿。<a href="Focus40.csv">下载测量表</a>')+'<main>'
for r in sorted(rows('Focus40.csv')[1:],key=lambda r:float(r[6])):
 assert float(r[7])>float(r[6]) and float(r[8])>float(r[6])
 s+=card('Focus40/'+r[0]+'.jpg',f'{r[0]}　{r[1]}　·　第 {r[2]} 帧　｜　全段最低 {float(r[6]):.3f} → {float(r[8]):.3f}')
save('Focus40.html',s+'</main></html>')
s=page('阿闪 × 缆山　/　UFE 对战记录','主工程 Play 模式。通过编辑器临时挂接阿闪模型，保留 P1 Ellen 的碰撞盒与战斗判定。训练局由脚本摆位和出招，CPU 局由脚本调用 P1 招式，P2 由电脑控制。下图为命中或格挡后的画面，体力按 P1 / P2 排列。记录表含完整事件，截图有数量上限。')
for d,title in [('Training20','训练对战'),('VersusB','CPU 对战 · 第二次测试'),('Versus20','CPU 对战 · 第一次测试')]:
 s+=f'<h2>{title}　<a href="{d}/events.csv">事件记录</a></h2><main>'
 for r in rows(d+'/events.csv'):
  if not r[1][0].isdigit():last=r[1];continue
  tag={'hitP1':'阿闪命中','guardP2':'对手格挡','hitP2':'阿闪受击'}.get(last.split('_')[0],last)
  s+=card(d+'/'+r[1]+'.jpg',f'{tag}　{last.partition("_")[2]}　·　F{r[0]}　｜　{r[2]} / {r[3]}')
 s+='</main>'
save('Battle.html',s+'</html>')
for file in ['index.html','deliver20.py']:
 src=read(file)
 if 'Focus40.html' not in src:
  assert '<a href="Comparison20.png"' in src
  save(file,src.replace('<a href="Comparison20.png"','<a href="Focus40.html">40 段压缩对照</a><a href="Battle.html">UFE 对战</a><a href="Comparison20.png"'))
f=read('final20.py')
if '814,842' not in f:
 assert "np.save('sculpt18.npy',v)" in f
 save('final20.py',f.replace("np.save('sculpt18.npy',v)","""# 86, frame 21. Redistribute tension along the left leg.
for index in [814,842]:
 k='trousers_L'
 W[k][1][index]=(.53*np.array(W[k][1][index])+.47*np.array(src[k][1][index])).tolist()
np.save('sculpt18.npy',v)"""))
for file in ['index.html','Focus40.html','Battle.html']:
 for link in re.findall('(?:href|src)="([^"]+)"',read(file)):
  if '$' not in link and not Path(link).exists():print('missing',link)
for f in ['arm_QA.csv','trousers_QA.csv']:
 rr=rows(f)[1:];print(f,len(rr),sum(float(x[4])>float(x[3]) and float(x[7])<float(x[6]) for x in rr),sum(float(x[3])<float(x[2]) and float(x[4])>float(x[2]) for x in rr))
 for i in [4,7]:print((min if i==4 else max)(rr,key=lambda x:float(x[i])))
a=rows('Unity197.csv')[1:];print(len(a),sum(int(x[1]) for x in a),max(float(x[2]) for x in a))
for f in ('Readback197.csv','FBX197.csv','Between.csv','DriverQA.csv','Final20.csv'):print(f,len(rows(f)),rows(f)[0][:7])
