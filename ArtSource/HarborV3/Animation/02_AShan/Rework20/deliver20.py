from pathlib import Path
from PIL import Image,ImageDraw
import csv,json
def read(f):return list(csv.reader(open(f,encoding='utf-8-sig')))[1:]
rows=read('Review197.csv');u=read('Unity197.csv');m=read('Readback197.csv');b=read('FBX197.csv');a=read('Final20.csv')
pics=sorted(Path('Play').glob('*.jpg'))
assert len(rows)==len(u)==len(m)==len(b)==len(pics)==197
assert all(not int(r[2])and not int(r[3])for r in read('Between.csv'))
data=[]
for i,r in enumerate(rows):
 assert r[0]==u[i][0]==m[i][0]==b[i][0]==a[i][0]==pics[i].stem.split('_')[1]
 assert float(a[i][4])==0 and not a[i][-1]
 if i%50==0:im=Image.new('RGB',(1100,650),'#16202e')
 x=i%10*110;y=(i%50)//10*130
 im.paste(Image.open(pics[i]).resize((110,110)),(x,y+17));ImageDraw.Draw(im).text((x+5,y),r[0],fill='#ffe975')
 if i%50==49 or i==196:im.save('UnitySheet%d.jpg'%(i//50),quality=95)
 data.append(dict(id=r[0],name=r[1],n=int(r[2]),start=int(m[i][2]),play=pics[i].as_posix(),frame=pics[i].stem.split('_')[-1],pic='review/%03d.jpg'%i,err=round(float(u[i][2]),3),stats=[[float(v)for v in r[j:j+6]]for j in [3,9,15,21]]))
assert sum(x['n']for x in data)==7036
page="""<!doctype html><html lang="zh"><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1"><title>阿闪 · 197 段动作复查</title>
<style>*{box-sizing:border-box}body{background:#111a23;color:#edf2f4;font:15px/1.55 'Microsoft YaHei',sans-serif;margin:0 auto;max-width:1480px;padding:20px}header,nav,main,article{display:flex;gap:14px}header,nav{align-items:center;flex-wrap:wrap}h1,h2{margin:6px 0}h1{font-size:22px}aside{width:215px}section{flex:1;min-width:0}button,input{font:inherit;color:inherit;background:#243446;border:0;border-radius:5px;padding:8px;cursor:pointer}input,aside button{width:100%;text-align:left}aside button{background:none}button:hover,.on{background:#3b546e}#list{overflow:auto;max-height:86vh}small,p{color:#b0bfd0}strong,a{color:#a9edd6}video,img{width:100%;display:block}article{align-items:center}figure{margin:0;width:29%}video{width:70%}table{width:100%;text-align:center;border-collapse:collapse}td,th{padding:6px;border-bottom:1px solid #344659}main{margin-top:14px}nav{margin-bottom:12px}header strong{margin-left:auto}@media(max-width:800px){main{display:block}aside{width:100%}#list{max-height:120px}article{display:block}figure,video{width:100%}body{padding:8px;font-size:12px}}</style>
<header><h1>阿闪　/　动作复查 20</h1><strong>197 段　·　7,036 帧</strong><a href="Focus40.html">40 段压缩对照</a><a href="Battle.html">UFE 对战</a><a href="Comparison20.png">新旧对照</a><a href="Review197.csv">检查表</a></header>
<main><aside><input id=q placeholder="编号或招名"><div id=list></div></aside><section><nav><h2 id=title></h2><button id=prev>上一招</button><button id=next>下一招</button><button id=again>重播本招</button><button id=minus>−1 帧</button><button id=plus>+1 帧</button><strong id=count></strong></nav>
<article><video id=v controls muted playsinline preload=auto poster="start20.jpg" src="Review20.mp4"></video><figure><img id=still><figcaption id=cap></figcaption></figure></article>
<p>视频按半速播放，四肢来自 Maya 逐帧回读。右图为 Unity Play 单帧烘焙网格。下排分别取左右肘、左右膝的最大弯曲帧。</p>
<img id=deep><table><thead><tr><th>部位</th><th>屈曲帧</th><th>弯曲角度</th><th>最短边比 19 → 20</th><th>最长边比 19 → 20</th></tr></thead><tbody id=stats></tbody></table>
<p>比值按整段动作、整条手臂或裤腿统计，各自以静态边长为 1。最短比下降表示局部压缩增加。控制绑定使用角度驱动辅助骨，动作库已烘焙。这里未测试实战连招混合及真机性能。</p></section></main>
<script>const data=DATA;const $=s=>document.getElementById(s),v=$('v');let i=45,r=data[i];function menu(){ $('list').replaceChildren();data.forEach((d,k)=>{if(!(d.id+' '+d.name).toLowerCase().includes($('q').value.toLowerCase()))return;let el=document.createElement('button');el.textContent=d.id+'　'+d.name;el.onclick=()=>pick(k,true);if(i===k)el.className='on';$('list').append(el)})}
function jump(f){v.currentTime=(r.start+Math.max(0,Math.min(r.n-1,f))+.12)/30}
function pick(k,play=false){i=(k+data.length)%data.length;r=data[i];v.pause();$('title').textContent=r.id+'　'+r.name;$('still').src=r.play;$('deep').src=r.pic;$('cap').textContent='Unity F'+r.frame+' · 最大偏差 '+r.err+' mm';$('stats').innerHTML=r.stats.map(([f,a,l,n,h,m],j)=>'<tr><td>'+['左肘','右肘','左膝','右膝'][j]+'</td><td>'+f+'</td><td>'+a+'°</td><td>'+l+' → '+n+'</td><td>'+h+' → '+m+'</td></tr>').join('');menu();let el=document.querySelector('.on');if(el)$('list').scrollTop=el.offsetTop-$('list').offsetTop-100;if(v.readyState)jump(0);if(play)v.play()}
$('prev').onclick=()=>pick(i-1,true);$('next').onclick=()=>pick(i+1,true);$('again').onclick=()=>pick(i,true);$('q').oninput=menu;v.onloadedmetadata=()=>jump(0);function frame(){return Math.floor(v.currentTime*30)-r.start}
for(let [id,n] of [['minus',-1],['plus',1]])$(id).onclick=()=>{v.pause();jump(frame()+n)}
function tick(){let f=frame();if(!v.paused&&f>=r.n){v.pause();jump(r.n-1)}$('count').textContent='F'+Math.min(r.n,Math.max(f+1,1))+' / '+r.n;requestAnimationFrame(tick)}pick(i);tick()</script></html>"""
Path('index.html').write_text(page.replace('DATA',json.dumps(data,ensure_ascii=False)),encoding='utf8')
print('verified',len(data))

