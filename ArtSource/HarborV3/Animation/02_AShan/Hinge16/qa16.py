from skin import *
from PIL import Image,ImageDraw,ImageFont
import re,hashlib
J=D/'JointPlay';root=D.parents[4];stage=root/'Assets/New_Model/HarborV3/02_AShan'
def panel(file,groups,first,second):
 im=Image.new('RGB',(1320,975),'#101926');dr=ImageDraw.Draw(im)
 for y,group in enumerate(groups):
  for j,(label,stem) in enumerate(group):
   pic=Image.open(J/(stem+'.jpg')).convert('RGB')
   im.paste(pic.resize((422,422),Image.Resampling.LANCZOS),(16+434*j,50+481*y))
   dr.text((17+434*j,23+481*y),[first,second][y]+'   /   '+label,font=ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',21),fill='#d3f5a8',anchor='lm')
 im.save(D/file,quality=96)
panel('Detail16.jpg',[[('侧面','ArmAS00_R_0'),('斜侧','ArmAS00_R_45'),('背侧','ArmAS00_R_135')],[('左肘','ArmBS00_L_45'),('36   F10  右肘','Arm36_R_0'),('88   F40  左肘','Arm88_L_0')]],'架势一 · 右肘','屈肘观察')
panel('Lens16.jpg',[[('F4  侧面','LensA07F4_20'),('F4  正侧','LensA07F4_-40'),('F4  斜后','LensA07F4_75')],[('F7  侧面','LensA08F7_20'),('F8  正侧','LensA08F8_-40'),('F8  侧面','LensA08F8_20')]],'A07 袖击','A08 抬腕')
def read(k):return list(csv.DictReader(open(D/k,encoding='utf-8-sig')))
def digest(f):return hashlib.sha256(f.read_bytes()).hexdigest()
s=json.load(open(D/'PlaySummary.json'));L=read('LimbSurface.csv')
s['samplesPerDirection']=len(L);s['states']=len(rows);s['slots']=len(json.load(open(D/'Slots.json'))['slots']);s['source']=digest(D/'02_AShan.ma')
assert s['source']==digest(D.parents[2]/'Characters/02_AShan/Elbow14/02_AShan_Elbow14.ma')
s['peakSurfaceMm']={k:10*max(float(x[k]) for x in L) for k in list(L[0])[2:]}
s['playPhotos']=len(list(J.glob('*.jpg')))
s['checkFrames']={}
for name,n in [('UnityFull',197),('Extra14',197),('JointFinal',197),('MayaSubframes',10901),('UnityBetween',10901),('UnityStress',121),('StressProbes',121),('GlassCheck',197),('StressTest',121)]:
 q=read(name+'.csv')
 assert len(q)==n and all(not r.get('contacts') and not r.get('intersections') and float(r['reverse'])==0 for r in q),name
 s['checkFrames'][name]=n
for name,n in [('UnityClipsSelf',7036),('UnityStressSelf',121),('MayaClipsSelf',7036),('MayaStressSelf',121)]:
 q=read(name+'.csv');assert len(q)==n and all(sum(int(x[k]) for k in ['arm_L','arm_R','trousers_L','trousers_R'])==0 for x in q)
 s['checkFrames'][name]=n
s['stressMaxMm']=10*max(float(x['surfaceCm'])for x in read('UnityStress.csv'))
s['bakedFbx']={}
for s0,d0 in [('Motion.fbx','Moves02/Motion.fbx'),('Skin.fbx','Moves02/AShan.fbx'),('Skin.fbx','02_AShan.fbx'),('Stress08.fbx','02_AShan_Motion.fbx')]:
 assert digest(D/s0)==digest(stage/d0);s['bakedFbx'][d0]=digest(stage/d0)
s['seamsMaxCm']=max(max(float(q)for q in x[1:])for x in csv.reader(open(J/'seams.csv',encoding='utf-8-sig')))
s['pairCount']=sum(sum('/' in q for q in np.load(D/(name+'.npz'))['labels'].tolist())for name in ['UnityFull','Extra14'])
s['lampLengthDriftCm']=max(float(x['lightLengthErrorCm'])for x in read('JointQA.csv'))
assert s['frames']==s['samplesPerDirection']==7036 and s['states']==197 and s['pairCount']==455
assert not(s['outside'] or s['missing'] or s['flip'] or s['collisions'] or s['below1mm'])
assert max(sum(x>0 for x in v0)for js,ww in weights.values()for v0 in ww)==2
assert len(list(J.glob('*_0.jpg')))>=197
s['mayaMcp']=json.load(open(D/'MayaMCP16.json',encoding='utf8'))['success']
s['editor']='2022.3.62f2c1 / Windows / TwoBones / Intel Arc 130T / AShanMotion'
s['extraMinFloorMm']=min(float(x['floor'])for x in read('UnityBetween.csv'))*10
s['shafts']=json.load(open(D/'Axes.json'))
s['lengths']=json.load(open(D/'LimbLengths.json'))
json.dump(s,open(D/'AllChecks.json','w'),indent=1)
print(s['checkFrames'],s['peakSurfaceMm'],s['playPhotos'],s['pairCount'])
html=(D/'UnityReview.html').read_text(encoding='utf8')
if 'Detail16.jpg' not in html:html=html.replace('<h2>逐招双向定格','<section><a href="Detail16.jpg"><img src="Detail16.jpg"></a><a href="Lens16.jpg"><img src="Lens16.jpg"></a></section><p>屈肘分离观察与镜框避让复测。单击图片可放大。<a href="AllChecks.json">完整检查结果</a></p><h2>逐招双向定格')
assert html.count('<article>')==197 and html.count('<button')==197
(D/'UnityReview.html').write_text(html,encoding='utf8')
