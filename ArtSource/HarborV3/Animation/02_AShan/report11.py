from skin import *
from PIL import Image, ImageDraw, ImageFont
import subprocess,html
L=D/'JointPlay';old=D/'Anatomy11'/'OriginalPlay'
def font(n):return ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',n)
def title(draw,x,y,s,size=22,c='#DDE8F1'):draw.text((x,y),s,font=font(size),fill=c,anchor='lm')
def pic(base,name):return Image.open(base/(name+'.jpg')).convert('RGB')
def sheet(file,items):
 a=Image.new('RGB',(1336,976),'#111c29');dr=ImageDraw.Draw(a)
 for y,(folder,label) in enumerate([(old,'修正前'),(L,'修正后')]):
  for j,(n,desc) in enumerate(items):
   p=pic(folder,n) if n!='hem' else (Image.open(D/'HemBefore.jpg') if y==0 else pic(L,'knee_R_88F40_15'))
   if n.endswith('_0'):p=p.crop((75,112,380,417))
   a.paste(p.resize((432,432),Image.Resampling.LANCZOS),(12+444*j,47+486*y))
   title(dr,16+444*j,23+486*y,label+'    '+desc,21,'#BAEF86' if y else '#C8DAE8')
 a.save(D/file,quality=96)
sheet('UnityJoints.jpg',[('AS00_0','AS00  /  全身'),('elbow_R_AS00F1_15','右肘  /  架势一'),('knee_R_AS00F1_-25','右膝  /  架势一')])
sheet('UnityBend.jpg',[('elbow_L_BS00F1_15','左肘  /  架势二'),('knee_L_BS00F1_15','左膝  /  架势二'),('knee_R_88F40_15','88  /  F40  提膝')])
sheet('UnityAction.jpg',[('elbow_R_36F10_15','36  /  F10  回冲'),('elbow_R_88F40_15','88  /  F40  屈肘'),('knee_R_88F40_-25','88  /  F40  提膝')])
movie=subprocess.Popen(['ffmpeg','-loglevel','error','-y','-f','rawvideo','-pix_fmt','rgb24','-s','1120x656','-r','30','-i','-','-an','-vcodec','libx264','-crf','16','-pix_fmt','yuv420p','-movflags','+faststart',str(D/'UnityReview.mp4')],stdin=subprocess.PIPE)
for code in ['AS00','59','BS00','60','36','88','AS04','B06','40','61','B08','S03']:
 r=next(x for x in rows if x['id']==code)
 for t in range(1,r['total']+1):
  im=Image.new('RGB',(1120,656),'#101B28');dr=ImageDraw.Draw(im)
  title(dr,22,29,'阿闪     /     '+code+'   '+r['name'],24)
  title(dr,857,29,'F '+str(t).zfill(3)+'  /  '+str(r['total']).zfill(3)+'      0.5×',22)
  for j,(folder,label) in enumerate([(old,'旧网格'),(L,'Anatomy11 同动作')]):
   a=pic(folder,code+'F%03d'%t);im.paste(a.resize((544,544),Image.Resampling.LANCZOS),(12+552*j,56))
   title(dr,14+552*j,625,label,22,'#C1F68D' if j else '#C0CFDF')
  movie.stdin.write(im.tobytes())
movie.stdin.close();assert movie.wait()==0

import html
stats=list(csv.DictReader(open(D/'JointQA.csv',encoding='utf-8-sig')))
checks=list(csv.DictReader(open(D/'UnityFull.csv',encoding='utf-8-sig')))
assert len(stats)==len(checks)==len(rows)==197
page="""<!doctype html><html lang="zh"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>阿闪 02 · Unity 逐招复测</title>
<style>body{max-width:1260px;margin:0 auto;padding:26px;background:#111c29;color:#e2ecf3;font:16px/1.7 'Microsoft YaHei',sans-serif}h1,h2,b{color:#c3f387}section{display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:16px}article{background:#263545;padding:14px;border-radius:10px}img{width:100%;display:block}article img{width:50%;display:inline-block}video{width:100%;max-height:70vh}input{width:94%;font:inherit;padding:12px;background:#fff;border-radius:6px}a{color:#a7dafa}small{color:#b8ccde}nav{position:sticky;top:0;background:#111c29;padding:10px 0}</style>
<h1>02 &nbsp; 阿闪 &nbsp; / &nbsp; 肘膝与逐招回归</h1>
<p><a href="Anatomy11/Neutral.html">旋转查看无动画模型</a>　<a href="Anatomy11/UpperBody.jpg">上肢对照</a>　<a href="Anatomy11/UnityRest.jpg">Unity 中性网格</a></p><p>Unity 2022.3.62f2c1 · Play 采样 · 60 fps · 197 段 · 7,036 帧 · 双朝向。左旧右新的视频以半速展示。截图取自同一采样帧的蒙皮网格。命中、防守与落空是独立演示，未接管正式战斗判定。</p>
<video controls muted preload="metadata" poster="UnityJoints.jpg" src="UnityReview.mp4"></video>
<section>"""
for a in ['UnityJoints','UnityBend','UnityAction']:page+=f'<a href="{a}.jpg"><img src="{a}.jpg"></a>'
page+='''</section><p><a href="JointQA.csv">Maya 与 Unity 对照</a>　<a href="UnityFull.csv">Play 网格检查</a>　<a href="JointPlay/seams.csv">循环及切换</a>　<a href="StressFinal.csv">121 帧附加压力测试</a></p>
<h2>逐招双向定格</h2><p>优先显示首次动作事件帧，无事件则取第 1 帧。相交只统计指定部件组合。边长倍率为整个人物网格的极值，包含衣物、拉链和装饰。</p>
<nav><input id="q" placeholder="输入编号、招式名称、输入或架势　例如 88、快光、AS00"></nav><section>'''
for r,s,c in zip(rows,stats,checks):
 i=r['id'];assert i==s['id']==c['id']
 page+=f'<article><b>{i}　{html.escape(r["name"])}</b><br>{r["stance"]}　{html.escape(r["input"])}　F{max(1,r["first"])} / {r["total"]}<br>'
 for d in [0,1]:
  u=f'JointPlay/{i}_{d}.jpg';assert (D/u).is_file()
  page+=f'<a href="{u}"><img loading="lazy" src="{u}"></a>'
 page+=f'<br><small>骨点偏差 {float(s["bonesCm"])*10:.3f} mm　表面偏差 {float(s["unitySurfaceCm"])*10:.3f} mm<br>边长 {float(c["min"]):.2f} – {float(c["max"]):.2f} 倍　翻面 {int(float(c["reverse"]))}　相交 {c["intersections"] or "0"}</small></article>'
page+='''</section><script>document.querySelector("input").oninput=e=>document.querySelectorAll("article").forEach(a=>a.hidden=!a.textContent.toLowerCase().includes(e.target.value.trim().toLowerCase()))</script></html>'''
(D/'UnityReview.html').write_text(page,encoding='utf-8')

from skin import *
L=D/'JointPlay'
def load(p):
 return {(i,t):(float(h),int(j))for f in p.glob("Ground*.csv") for i,t,h,j in csv.reader(open(f,encoding='utf-8-sig'))}
old=load(D/'Anatomy11'/'OriginalPlay');new=load(L);assert old.keys()==new.keys() and len(new)==10709
parts=list(csv.reader(open(D/'Ranges.csv')))
nm={r['id']:r['name']for r in rows}
bad=set()
with open(D/'GroundReview.csv','w',encoding='utf-8-sig',newline='')as f:
 w=csv.writer(f);w.writerow(['编号','动作','帧','修复前最低点mm','当前最低点mm','当前最低部件','低于地面超过1mm'])
 for (i,t),(h,j) in sorted(new.items(),key=lambda k:k[1][0]):
  if h<-.1:bad.add(i)
  w.writerow([i,nm[i],t,round(old[i,t][0]*10,5),round(h*10,5),next(k[4:] for k,a,b in parts if int(a)<=j<int(a)+int(b)),int(h<-.1)])
print('subframes',len(bad))
p=D/'UnityReview.html';txt=p.read_text(encoding='utf-8')
txt=txt.replace('<h2>逐招双向定格','''<p><a href="GroundReview.csv">帧间最低点对照与问题帧</a>　<a href="UnityStress.csv">压力动作 Play 实测</a>　<a href="JointNotes.md">检查范围与限制</a></p><p>7,036 个整帧的指定部件检查未检出翻面或相交。帧间另测 10,709 个采样点，67 段动作共 153 个点低于地面超过 1 毫米，最大为 AS06 的第 1.5 帧，约 13.46 毫米。</p><h2>逐招双向定格''')
p.write_text(txt,encoding='utf-8')
from html.parser import HTMLParser
class Links(HTMLParser):
 def handle_starttag(self,tag,attrs):
  for k,value in attrs:
   if k in ('href','src','poster'):assert (D/value).is_file(),value
Links().feed(txt)
for f in [D/'Skin.fbx',D/'Motion.fbx',D/'Stress08.fbx']:
 target=D.parents[3]/'Assets/New_Model/HarborV3/02_AShan'
 for name in {'Skin.fbx':['02_AShan.fbx','Moves02/AShan.fbx'],'Motion.fbx':['Moves02/Motion.fbx'],'Stress08.fbx':['02_AShan_Motion.fbx']}[f.name]:
  assert f.read_bytes()==(target/name).read_bytes()
print('links, FBX verified')
