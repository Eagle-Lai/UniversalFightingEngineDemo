from skin import *
L=D/'JointPlay'
def load(p):
 return {(i,t):(float(h),int(j))for f in p.glob("Ground*.csv") for i,t,h,j in csv.reader(open(f,encoding='utf-8-sig'))}
old=load(D/'Round06');new=load(L);assert old.keys()==new.keys() and len(new)==10709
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
txt=txt.replace('<h2>逐招双向定格','''<p><a href="GroundReview.csv">帧间最低点对照与问题帧</a>　<a href="UnityStress.csv">压力动作 Play 实测</a>　<a href="JointNotes.md">检查范围与限制</a></p><p>7,036 个整帧的指定部件检查未检出翻面或相交。帧间另测 10,709 个采样点，67 段动作共 154 个点低于地面超过 1 毫米，最大为 AS06 的第 1.5 帧，约 13.46 毫米。</p><h2>逐招双向定格''')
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
