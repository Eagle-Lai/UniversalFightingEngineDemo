from pathlib import Path
import hashlib,zipfile,json,numpy as np
D=Path(__file__).resolve().parents[1];root=D.parents[3];S=D.parents[1]/'Characters'/D.name;U=root/'Assets/New_Model/HarborV3'/D.name
P='../../Characters/02_AShan/'
V=np.load(D/'poses.npz')['points']*[-1,1,1];u=np.loadtxt(D/'Play.csv',delimiter=',')
diff=np.abs(np.c_[V.min(1),V.max(1)]-100*u[:,1:7])
assert diff.max()<.001 and len(u)==121
assert (D/'Skin.fbx').read_bytes()==(U/'02_AShan.fbx').read_bytes()
assert (D/'Baked.fbx').read_bytes()==(U/'02_AShan_Motion.fbx').read_bytes()
for f in S.glob('*.png'):assert f.read_bytes()==(D/f.name).read_bytes()==(U/f.name).read_bytes()
for file in [*D.glob('*.ma'),*S.glob('*.ma'),*S.glob('*.fbx'),*D.glob('*.fbx')]:assert b'UniversalFightingEngineDemo' not in file.read_bytes(),file
a=json.loads((D/'readback.json').read_text());q=json.loads((D/'deformation.json').read_text())
assert all(x['relocated'] and not x['invalid'] and x['maxPointDelta']<.0001 for x in a.values())
assert not any(a['Rig.ma']['defects'].values()) and not q['zeroUV'] and not q['overlapRectPixels']
json.dump(dict(maxCm=float(diff.max()),coordinateFlip='X',frameErrorsCm=diff.max(1).tolist()),open(D/'UnityDelta.json','w'),indent=1)
assert json.load(open(D/'MeshDelta.json'))['maxCm']<.001
assert not any(any(h)for h in json.load(open(D/'collision.json'))['hits'].values())
assert not any(any(h)for h in json.load(open(D/'folds.json')).values())
assert 'outside=0' in (D/'Play.txt').read_text() and 'missing=0' in (D/'Play.txt').read_text()
frames=[1,6,11,16,23,28,30,42,50,80,100,106,110,115]
labels='中性 游闪 突闪 深蹲 抬腕 快光F8 反冲F10 切肩 转肘 抬膝 跳起 落地 受击 反掌'.split()
html="""<!doctype html><html lang=zh-CN><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1"><title>02 阿闪 · 模型验收</title>
<style>body{background:#141925;color:#eff1fc;max-width:1340px;margin:auto;padding:4vw;font:16px/1.65 system-ui}h1{font-size:clamp(36px,6vw,80px);margin:.2em 0}h2{margin-top:2em}small,a,strong{color:#dbed57}section{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,245px),1fr));gap:14px}img{width:100%;display:block;object-fit:contain;background:#293344;cursor:zoom-in}figure{margin:0}figcaption{padding:8px 0;color:#c3cadc}main{display:grid;grid-template-columns:1fr 1fr;gap:14px}input{width:100%;accent-color:#d6ee24}button{padding:10px;background:#30384b;color:white;border:0;margin:3px;cursor:pointer}button.sel{color:#141925;background:#d6ee24}table{border-collapse:collapse;width:100%;font-size:14px}td,th{border-bottom:1px solid #384150;padding:10px;text-align:right}td:first-child,th:first-child{text-align:left}p{max-width:80ch;color:#c3cadc}</style>
<small>雾港夜赛　 /　 02　 /　 ELLEN</small><h1>阿闪 · 第二轮精修</h1>
<p>Unity 2022.3 主工程实拍　·　174 cm　 /　66,382 三角面　 /　83 骨　 /　30 fps</p>
<main><img id=hero src=Play001.png><img src=PlayFace.png></main>
<h2>压力测试　<span id=title></span></h2><input type=range min=0 max=13 value=0 id=scrub><div id=btn></div>
<p>拖动滑块查看 14 张独立 Play 抓帧，点击图片查看大图。帧号按测试时间轴排列。快光从第 21 帧开始，极速折返从第 41 帧开始。测试压缩了过渡动作，未接战斗判定。</p>"""
def grid(title,items):
 global html
 html+='<h2>'+title+'</h2><section>'+''.join(f'<figure><img loading=lazy src="{f}"><figcaption>{name}</figcaption></figure>' for f,name in items)+'</section>'
grid('上版与精修版 · Unity 实拍',[('V1/PlayFace.png','上版 · 刘海与立领'),('PlayFace.png','新版 · 分层卷发与开口领'),('V1/Play011.png','上版 · 突闪'),('Play011.png','新版 · 突闪')])
grid('关节与表情 · Unity 实拍',[('PlayPortrait.png','脸部侧面'),('PlayElbow.png','深屈肘'),('PlaySquat.png','深蹲膝窝'),('PlayGrip.png','握拳'),('V1/PlayFist.png','中间版 · 腕部过折'),('PlayFist.png','最终版 · 前臂对齐')])
html+='<h2>压力测试与资源变化</h2><table><tr><th>测量项</th><th>上版</th><th>本版</th></tr>'
for name,old,current in [('最大边长倍率','2.055','1.544'),('右裤腿最小边长倍率','0.170','0.495'),('肘膝上下段检出交叉的帧数合计','6','0'),('左臂与主包交叉帧数','3','0'),('UV 面积利用率','52.89%','73.59%'),('蒙皮渲染器','68','1'),('网格内存 · 编辑器 MiB','5.28','6.96')]:
 html+=f'<tr><td>{name}</td><td>{old}</td><td>{current}</td></tr>'
html+='</table><p>121 帧 · 49 组分件与 4 处关节上下段复测。仅统计指定部位的非共面三角形相交。双骨版 Unity 实测 40,571 个顶点，逐帧对照 Maya 的最大差小于 0.000436 cm。移动端尚未真机验证。</p>'
grid('Unity 局部实拍',[(f'Play{k}.png',l)for k,l in zip(['Gear','Beam','Knee'],['露指手套与腕灯','右腕发射轴','抬膝与腰包'])])
grid('同机位 · Unity 编辑器',[(f.name,f.stem[6:])for f in sorted(D.glob('Unity_*.png'))])
html+='<div style="overflow:auto"><table><tr><th>角色</th><th>蒙皮件</th><th>Unity 顶点</th><th>三角面</th><th>骨骼</th><th>网格 MiB</th></tr>'
for line in (D/'UnitySpecs.txt').read_text().splitlines():
 x=line.split('|');html+='<tr>'+''.join('<td>'+y+'</td>'for y in [x[0],x[1],x[2],x[3],x[12],f'{int(x[-1])/1048576:.2f}'])+'</tr>'
html+='</table></div><p>网格内存来自编辑器 Profiler API，不包含贴图、动画或设备开销。七人的 UV、法线与切线通道均存在。阿闪使用独立的 ORM 着色器，另外六人使用项目预览底色着色器。</p>'
grid('模型转面 · 离线网格渲染',[(P+f+'.jpg',l)for f,l in zip('Front Side Back Top Hero Face Pouch Wrist Foot Rigging Checks'.split(),'正面 侧面 背面 顶面 三分之四 脸部 双带腰包 发射器 运动鞋 三角化线框 UV棋盘'.split())])
grid('源贴图 · 2048²',[(f'02_AShan_{k}.png',k)for k in ['BaseColor','ORM','Lights','Normal']])
grid('历史试制与修复 · 每组左旧右新',[(P+'BeforeWrist.jpg','指根露肤'),(P+'Wrist.jpg','调整露指边缘'),(P+'BeforeFace.jpg','帽沿被领口截断'),(P+'Face.jpg','帽沿重新走线'),('BeforeKnee.png','裤腿进入包底'),('PlayKnee.png','调整抬膝和袜口'),('BeforeUnity.png','同帧强制抓图错位'),('Play028.png','分帧更新后复抓')])
html+='<h2>复测记录</h2><p>121 帧包围盒与 Maya 最大差 %.6f cm。蒙皮、挂点与包围盒通过本次压力测试。近景仍可见部分折面、发束重复及肩腋层叠。尚未完成手机实机和正式对局验收。</p>'%diff.max()
html+='<p>'+ '　'.join('<a href="'+f+'">'+f+'</a>' for f in ['README.md','readback.json','deformation.json','UnityDelta.json','Play.csv','Release.txt','UnitySpecs.txt','collision.json','folds.json','Mobile.txt','MeshDelta.json'])+'</p>'
html+='<script>const frames='+json.dumps(frames)+',labels='+json.dumps(labels)+""";const q=id=>document.getElementById(id);function show(i){q('hero').src='Play'+String(frames[i]).padStart(3,'0')+'.png';q('title').textContent='F'+frames[i]+' · '+labels[i];q('scrub').value=i;[...q('btn').children].forEach((b,j)=>b.className=j==i?'sel':'')}labels.forEach((l,i)=>{let b=document.createElement('button');b.innerText=l;b.onclick=()=>show(i);q('btn').appendChild(b)});q('scrub').oninput=e=>show(+e.target.value);show(0);document.querySelectorAll('img').forEach(x=>x.onclick=()=>window.open(x.src,'_blank'))</script></html>"""
(D/'index.html').write_text(html,encoding='utf8')
files=[f for d in [S,D,U] for f in d.rglob('*') if f.is_file() and f.suffix not in ['.zip','.log','.sha256'] and f.name!='poses.npz']+[U.with_suffix('.meta')]
out=D/'AShan_02_Portable.zip'
hashes={p.relative_to(root).as_posix():hashlib.sha256(p.read_bytes()).hexdigest() for p in files}
with zipfile.ZipFile(out,'w',8,compresslevel=5) as z:
 for f in files:z.write(f,f.relative_to(root))
 z.writestr('AShan_SHA256.txt',''.join(v+'  '+k+'\n' for k,v in hashes.items()))
with zipfile.ZipFile(out) as z:
 for k,v in hashes.items():assert hashlib.sha256(z.read(k)).hexdigest()==v
digest=hashlib.sha256(out.read_bytes()).hexdigest();(D/'AShan_02_Portable.sha256').write_text(digest+'  '+out.name)
print(len(hashes),out.stat().st_size,digest)

