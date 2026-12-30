from skin import *
from PIL import Image, ImageDraw, ImageFont
import subprocess,html
L=D/'JointPlay';old=D.parent/'Rig14'/'JointPlay'
def font(n):return ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',n)
def title(draw,x,y,s,size=22,c='#DDE8F1'):draw.text((x,y),s,font=font(size),fill=c,anchor='lm')
def pic(base,name):return Image.open(base/(name+'.jpg')).convert('RGB')
def sheet(file,items):
 a=Image.new('RGB',(1336,976),'#111c29');dr=ImageDraw.Draw(a)
 for y,(folder,label) in enumerate([(old,'第 14 版'),(L,'第 15 版')]):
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
  title(dr,22,29,'阿闪 · 第 15 版     /     '+code+'   '+r['name'],24)
  title(dr,857,29,'F '+str(t).zfill(3)+'  /  '+str(r['total']).zfill(3)+'      0.5×',22)
  for j,(folder,label) in enumerate([(old,'第 14 版 · 旧动作'),(L,'第 15 版 · 重制动作')]):
   a=pic(folder,code+'F%03d'%t);im.paste(a.resize((544,544),Image.Resampling.LANCZOS),(12+552*j,56))
   title(dr,14+552*j,625,label,22,'#C1F68D' if j else '#C0CFDF')
  movie.stdin.write(im.tobytes())
movie.stdin.close();assert movie.wait()==0

import html
stats=list(csv.DictReader(open(D/'JointQA.csv',encoding='utf-8-sig')))
checks=list(csv.DictReader(open(D/'UnityFull.csv',encoding='utf-8-sig')))
assert len(stats)==len(checks)==len(rows)==197
ex=list(csv.DictReader(open(D/'Extra14.csv',encoding='utf-8-sig')))
summary=json.load(open(D/'PlaySummary.json'))
chapters={};cursor=0
for r0 in rows:
 chapters[r0['id']]=cursor/30
 cursor+=r0['total']
page="""<!doctype html><html lang="zh"><title>阿闪 · 第 15 版动作检查</title><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>阿闪 02 · Unity 逐招复测</title>
<style>body{max-width:1260px;margin:0 auto;padding:26px;background:#111c29;color:#e2ecf3;font:16px/1.7 'Microsoft YaHei',sans-serif}h1,h2,b{color:#c3f387}section{display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:16px}article{background:#263545;padding:14px;border-radius:10px}img{width:100%;display:block}article img{width:50%;display:inline-block}video{width:100%;max-height:70vh}input{width:94%;font:inherit;padding:12px;background:#fff;border-radius:6px}a{color:#a7dafa}small{color:#b8ccde}button{font:inherit;color:#132137;background:#c3f387;border:none;border-radius:5px;padding:5px 12px;margin-top:10px;cursor:pointer}nav{position:sticky;top:0;background:#111c29;padding:10px 0}</style>
<h1>02 &nbsp; 阿闪 &nbsp; / &nbsp; 第 14 版模型 · 第 15 版全动作重制</h1>
<p><a href="UnityClipsSelf.csv">肘膝主体自交逐帧明细</a>　<a href="UnityStress.csv">直立预览表面复核</a>　<a href="PlaySummary.json">网格复核汇总</a></p><p>Unity 2022.3.62f2c1 · Play 采样 · 60 fps · 197 段 · 7,036 帧 · 双朝向。左旧右新的视频以半速展示。截图取自同一采样帧的蒙皮网格。命中、防守与落空是独立演示，未接管正式战斗判定。</p>
<h2>AShanReview · 从静止进入播放</h2>
<section><video controls muted preload="metadata" poster="Preview15.jpg" src="Review15.mp4"></video><a href="Preview15.jpg"><img src="Preview15.jpg"></a></section>
<p>左侧为 121 帧 Unity 场景内采样，半速回看。右侧为同一角色在不同帧的实拍。<a href="LimbLengths.csv">各段骨长与屈曲角</a>　<a href="UnityBetween.csv">10,901 个帧间位置</a>　<a href="JointNotes.md">范围与剩余问题</a></p>
<h2>完整动作库 · 197 段</h2><p>Unity Play 获取的实际蒙皮顶点经离线重绘。左侧全身，右侧分离显示双肘和双膝。播放速度为原速的一半。可在下方按编号选择片段。</p><video id="all" controls muted preload="metadata" poster="Poster15.jpg" src="All197.mp4"></video><h2>两版对照 · Unity 同帧实拍</h2><video controls muted preload="metadata" poster="UnityJoints.jpg" src="UnityReview.mp4"></video>
<section>"""
for a in ['UnityJoints','UnityBend','UnityAction']:page+=f'<a href="{a}.jpg"><img src="{a}.jpg"></a>'
page+='''</section><p><a href="JointQA.csv">Maya 与 Unity 对照</a>　<a href="UnityFull.csv">Play 网格检查</a>　<a href="JointPlay/seams.csv">循环及切换</a>　<a href="StressTest.csv">121 帧直立预览</a></p>
<h2>极限姿势 · 27 迎膝 F12</h2><p>右裤腿上部一条边约由 1.25 厘米拉长到 2.25 厘米。图为该帧重绘，保留此处作为观察点。转身 AX1、BX1 的贴地足部标记单帧移动最高约 4.86 厘米，含转动。<a href="GroundPass1.csv">首轮帧间离地记录</a></p><a href="Risk27.jpg"><img loading="lazy" src="Risk27.jpg"></a><h2>逐招双向定格</h2><p>优先显示首次动作事件帧，无事件则取第 1 帧。相交只统计指定的 455 组部件。<a href="Extra14.csv">逐指复查</a>　<a href="LimbSurface.csv">逐帧形体偏差</a>　<a href="MayaSubframes.csv">Maya 帧间</a>　<a href="JointPlay/Ground0.csv">Unity 离地高度</a>。边长倍率为整个人物网格的极值，包含衣物、拉链和装饰。</p>
<nav><input id="q" placeholder="输入编号、招式名称、输入或架势　例如 88、快光、AS00"></nav><section>'''
for r,s,c,e in zip(rows,stats,checks,ex):
 i=r['id'];assert i==s['id']==c['id']
 page+=f'<article><b>{i}　{html.escape(r["name"])}</b><br>{r["stance"]}　{html.escape(r["input"])}　F{max(1,r["first"])} / {r["total"]}<br>'
 for d in [0,1]:
  u=f'JointPlay/{i}_{d}.jpg';assert (D/u).is_file()
  page+=f'<a href="{u}"><img loading="lazy" src="{u}"></a>'
 page+=f'<br><small>骨点偏差 {float(s["bonesCm"])*10:.3f} mm　表面偏差 {float(s["unitySurfaceCm"])*10:.3f} mm<br>手臂边长 {float(s["armMin"]):.2f} – {float(s["armMax"]):.2f} 倍<br>全身边长 {float(c["min"]):.2f} – {float(c["max"]):.2f} 倍　翻面 {int(float(c["reverse"]))}　相交 {c["intersections"] or e["intersections"] or "0"}</small><br><button onclick="jump({chapters[i]:.5f})">观看 {i} 的动作</button></article>'
page+='''</section><script>function jump(t){let player=document.getElementById("all");player.currentTime=t;player.scrollIntoView({block:"center"});player.play()}document.querySelector("input").oninput=e=>document.querySelectorAll("article").forEach(a=>a.hidden=!a.textContent.toLowerCase().includes(e.target.value.trim().toLowerCase()))</script></html>'''
(D/'UnityReview.html').write_text(page,encoding='utf-8')

