<!doctype html><html lang=zh-CN><meta charset=utf-8><meta name=viewport content="width=device-width, initial-scale=1"><title>雾港夜赛 · 动作审片</title>
<style>*{box-sizing:border-box}body{margin:0;background:#101923;color:#e7eff5;font:15px/1.65 "Microsoft YaHei UI",sans-serif}main{max-width:1340px;margin:auto;padding:18px 3%}header,.bar,nav{display:flex;gap:9px;flex-wrap:wrap;align-items:center}header{justify-content:space-between}h1,h2,p{margin:7px 0}h1{font-size:29px;letter-spacing:1px}h2{font-size:23px}small,aside,p{color:#acbfce}b{color:#ffc169}button,select,input{background:#203143;color:inherit;border:1px solid #344d63;border-radius:6px;padding:8px 11px;font:inherit;line-height:1.3;cursor:pointer}button:hover,.on{background:#8de3d3;color:#0c2731;border-color:#8de3d3}a{color:#90e4d3;text-decoration:none}section{padding:14px 0;border-top:1px solid #344555;margin-top:12px}.duo{display:grid;grid-template-columns:1fr 1fr;gap:12px}.duo img{width:100%;height:clamp(210px,34vh,415px);object-fit:contain;border-radius:7px;display:block;background:#c5d5dc}#ref{background:#222f3b}.bar{margin:10px 0}#rail{display:flex;overflow-x:auto;gap:6px;padding:6px 0 9px}#rail button{padding:6px 10px;white-space:nowrap}#rail .hit{border-color:#f5ac52}#grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(156px,1fr));gap:7px}#grid button{text-align:left;font-size:14px}#grid span{opacity:.72;font-size:12px;display:block}#caption{font-weight:bold}#name{width:min(330px,100%)}#q{width:152px}details{margin-bottom:10px}summary{cursor:pointer;color:#9ad7ce}#stamp{font-variant-numeric:tabular-nums}nav button{min-width:78px}code{color:#93dece}footer{padding:14px 0}@media(max-width:660px){.duo{grid-template-columns:1fr}.duo img{height:27vh}h1{font-size:22px}body{font-size:14px}}</style>
<main><header><div><small>HARBOR　/　MOTION REVIEW　　V3　·　60 FPS</small><h1>雾港夜赛　动作审片</h1></div><div>972 条主剪辑　＋　24 条受投<br><small>Unity 双向采样　·　逐招视觉验收未完成</small></div></header>
<nav id=units></nav><div class=bar><a href="speed.mp4">原速实录</a>　<a href="signature.mp4">四分之一速</a>　<a href="watch.mp4">位移复查</a>　<small>缆山 · 听雨 · 逐鸥 · 墨潮 · 驰轮 · 双拍</small></div><div class=bar><select id=name></select><button id=back>上一招</button><button id=next>下一招</button><button id=flip>换边</button><button id=play>连播采样图</button><button id=before>上版对照</button></div>
<div class=duo><div><div id=caption></div><a id=full target=_blank><img id=shot></a></div><div><div id=expect></div><a id=large target=_blank><img id=ref></a></div></div>
<div id=rail></div><div id=stamp></div><p id=desc></p><aside id=stats></aside>
<section><div class=bar><b>分镜对照</b><span id=boards class=bar></span></div>
<details><summary>查看方法、判读限制与原始数据</summary>
<p>点击帧号可定位，橙色边框代表文档时点。左图为 Unity 等距侧视或反向斜视，右图优先显示该帧的设计图，其他帧显示另一朝向。点击图片可查看原尺寸。连播使用稀疏抓图，速度不代表真实帧率。尾帧后另有一个边界采样。上版对照定位到最接近的旧版留图，以标注帧号为准。</p>
<p>完整播放请用工程中 HarborMotion 场景。检查值来自 Windows 编辑器 Play 模式。最低值按全部蒙皮顶点计算，包含装备。骨点位移包含飞行道具。超过 55 cm 或低于地面 1 cm 是排查提示。没有提示的招式仍须对照接触、滑步、穿插和节奏。</p>
<p>重叠记录以 retime 中的 16 条优先，其次为 pair5 中的 72 条，其他取 testA 至 testC。live6 记录主工程抽样。</p><div id=links></div></details>
<div class=bar><input id=q placeholder="编号、招名或动作描述"><select id=kind><option>全部</option><option>分镜</option><option>需复查</option><option>架势 A</option><option>架势 B</option><option>确认及拆投</option><option>受投</option></select><small id=count></small></div><div id=grid></div></section><footer><small>每人 162 条主剪辑和 4 条受投。练习路线与分镜切换请在 Unity 预览场景播放。</small></footer></main>
<script>
const marks={"06_LanShan_62": "F2 → F3 · 装备", "06_LanShan_64": "F23 → F24 · 装备", "06_LanShan_B14": "F8 → F9 · 肢体", "06_LanShan_B15": "F5 → F6 · 肢体", "06_LanShan_34": "F13 → F14 · 肢体", "06_LanShan_38": "F2 → F3 · 肢体", "06_LanShan_43": "F12 → F13 · 肢体", "06_LanShan_75": "F11 → F12 · 肢体", "06_LanShan_V09C22": "F18 → F19 · 受投根节点", "07_TingYu_41": "F2 → F3 · 装备", "07_TingYu_B12": "F11 → F12 · 装备", "07_TingYu_50": "F20 → F21 · 肢体", "07_TingYu_70": "F3 → F4 · 装备", "07_TingYu_77": "F5 → F6 · 装备", "07_TingYu_V10C22": "F16 → F17 · 受投根节点", "07_TingYu_V10C52": "F23 → F24 · 装备", "08_ZhuOu_53": "F1 → F2 · 肢体", "08_ZhuOu_B16": "F1 → F2 · 肢体", "08_ZhuOu_28": "F13 → F14 · 肢体", "08_ZhuOu_43": "F12 → F13 · 肢体", "08_ZhuOu_85": "F11 → F12 · 肢体", "08_ZhuOu_V11C22": "F16 → F17 · 受投根节点", "08_ZhuOu_V11C52": "F22 → F23 · 受投根节点", "09_MoChao_A01": "F4 → F5 · 装备", "09_MoChao_A13": "F4 → F5 · 肢体", "09_MoChao_B05": "F9 → F10 · 装备", "09_MoChao_58": "F11 → F12 · 肢体", "09_MoChao_63": "F8 → F9 · 装备", "09_MoChao_75": "F1 → F2 · 肢体", "09_MoChao_V06C22": "F19 → F20 · 受投根节点", "09_MoChao_V06C52": "F27 → F28 · 肢体", "10_ChiLun_35": "F2 → F3 · 肢体", "10_ChiLun_68": "F5 → F6 · 装备", "10_ChiLun_A03": "F13 → F14 · 装备", "10_ChiLun_A16": "F1 → F2 · 装备", "10_ChiLun_B16": "F1 → F2 · 装备", "10_ChiLun_39": "F13 → F14 · 装备", "10_ChiLun_48": "F8 → F9 · 装备", "10_ChiLun_62": "F10 → F11 · 装备", "10_ChiLun_70": "F9 → F10 · 肢体", "10_ChiLun_73": "F4 → F5 · 装备", "10_ChiLun_83": "F12 → F13 · 装备", "10_ChiLun_88": "F47 → F48 · 装备", "10_ChiLun_C21": "F13 → F14 · 装备", "10_ChiLun_V07C22": "F16 → F17 · 受投根节点", "10_ChiLun_V07C52": "F22 → F23 · 受投根节点", "11_ShuangPai_A13": "F1 → F2 · 肢体", "11_ShuangPai_V08C22": "F16 → F17 · 受投根节点", "11_ShuangPai_V08C52": "F23 → F24 · 受投根节点"};const db=__DATA__, $=id=>document.getElementById(id), us=Array.from(new Set(db.map(x=>x.unit))).sort(), chars=Object.fromEntries(db.filter(x=>x.who).map(x=>[x.unit,x.who]));
let cur,frame,side=0,timer,old=false;
const btn=(el,label,fun,css='')=>{let b=document.createElement('button');b.textContent=label;b.onclick=fun;b.className=css;$(el).append(b);return b}
function choose(k,t){
 stop();old=false;cur=db.find(x=>x.key===k)||db.find(x=>x.key==="06_LanShan_C51");let u=cur.unit;
 $('units').replaceChildren();us.forEach(x=>btn('units',x.slice(0,2)+'　'+chars[x],()=>choose(x+'_87'),u===x?'on':''));
 $('name').replaceChildren();db.filter(x=>x.unit===u).forEach(x=>$('name').add(new Option(x.id+'　'+x.name+'　·　'+x.total+' 帧',x.key)));$('name').value=cur.key;
 $('boards').replaceChildren();let wall=document.createElement('a');wall.href='wall'+parseInt(u)+'.html';wall.textContent='查看八格';wall.target='_blank';$('boards').append(wall);db.filter(x=>x.unit===u).flatMap(x=>x.qa.board).sort((a,b)=>a.table-b.table||a.f-b.f).forEach(b=>btn('boards',b.key.split('_').pop()+' · F'+b.f,()=>choose(b.key,b.f)));
 let qa=cur.qa;
 $('stamp').textContent=[cur.key,cur.src,'Maya 起帧 '+cur.start,cur.input,'生效或生成 '+(cur.at.join(' / ')||'—'),cur.kind,cur.body,cur.landing].filter(Boolean).join('　·　');
 $('desc').textContent=cur.window?'可接 '+cur.follow+'　'+cur.window:cur.equipment||'受投配对动作';
 $('stats').textContent='最低顶点　'+qa.low+' cm（F'+qa.at+'），上版 '+qa.old+' cm　｜　单帧最大位移　'+qa.peak+' cm · '+qa.bone+'　'+qa.notes.join(' · ')+(marks[cur.key]?'　'+marks[cur.key]:'');
 grid();draw(t||qa.board[0]?.f||cur.at[0]||1)
}
function draw(t){
 let a=cur.qa;frame=Number(t);let j=a.frames.indexOf(frame);if(j<0){j=0;frame=1}
 let b=a.board.find(z=>z.f===frame);
 const path=(s,dir=a.folder,f=frame)=>dir+'/'+cur.key+'_'+s+'_'+String(f).padStart(3,'0')+'.jpg';
 let prev=a.previous.reduce((x,y)=>Math.abs(x-frame)<=Math.abs(y-frame)?x:y);
 let left=path(side),right=old?path(side,a.was,prev):b?'frames/'+cur.key+'_'+frame+'.png':path(1-side);
 $('full').href=$('shot').src=left;$('large').href=$('ref').src=right;
 $('caption').textContent=chars[cur.unit]+'　'+cur.name+'　F'+frame+' / '+cur.total+(frame>cur.total?' 边界':'')+'　'+(side?'反向斜视':'侧视');
 $('expect').textContent=old?'上版 Unity　F'+prev:b?'原稿　'+b.label+' · '+b.goal:'换边对照　F'+frame;
 $('before').textContent=old?'返回对照':'上版对照';
 $('rail').replaceChildren();a.frames.forEach(f=>btn('rail','F'+f,()=>{stop();draw(f)},(f===frame?'on ':'')+(cur.at.includes(f)?'hit':'')));
 if(!timer)location.hash=cur.key+'~'+frame;
}
function stop(){clearInterval(timer);timer=null;$('play').textContent='连播采样图'}
function move(n){let a=$('name');choose(a.options[(a.selectedIndex+n+a.length)%a.length].value)}
$('back').onclick=()=>move(-1);$('next').onclick=()=>move(1);$('flip').onclick=()=>{side=1-side;draw(frame)};$('before').onclick=()=>{old=!old;draw(frame)};
$('name').onchange=e=>choose(e.target.value);
$('play').onclick=()=>{if(timer){stop();return}$('play').textContent='暂停';timer=setInterval(()=>{let a=cur.qa.frames;draw(a[(a.indexOf(frame)+1)%a.length])},330)};
function grid(){
 let count=0;$('grid').replaceChildren();let i=$('kind').selectedIndex,q=$('q').value.toLowerCase();
 for(let r of db)if(r.unit===cur.unit&&[true,r.qa.board.length,r.qa.notes.length,r.stance==='A',r.stance==='B',/^[CE]/.test(r.id),r.id.startsWith('V')][i]&&[r.id,r.name,r.body].join(' ').toLowerCase().includes(q)){
 let b=btn('grid',r.id+'　'+r.name,()=>{choose(r.key);scrollTo(0,0)},r===cur?'on':'');let s=document.createElement('span');s.textContent=(r.qa.notes.length?'△　':'')+r.total+' 帧　'+(r.input||'');b.append(s);count++}
 $('count').textContent=count+' 条'
}
$('q').oninput=$('kind').onchange=grid;
for(let dir of ['testA','testB','testC','pair5','retime','live6'])for(let f of ['play','detail','routes','probes']){if(['pair5','retime'].includes(dir)&&f==='routes')continue;let a=document.createElement('a');a.href=dir+'/'+f+'.csv';a.textContent=dir+' / '+f+'　';$('links').append(a)}
let [k,t]=location.hash.slice(1).split('~');choose(k,Number(t));
</script></html>
