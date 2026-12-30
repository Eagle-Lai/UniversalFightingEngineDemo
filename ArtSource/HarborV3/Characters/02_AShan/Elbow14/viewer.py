from elbow import *
parts=shape.parts
import base64
new=np.load(H/'Readma.npy');old=orig
def enc(v):return base64.b64encode(v.tobytes()).decode()
def stream(v):
 a,b,c=v[tri].transpose(1,0,2);n=np.cross(b-a,c-a)
 N=np.zeros_like(v);np.add.at(N,tri.ravel(),n.repeat(3,0));N/=np.maximum(np.linalg.norm(N,axis=1)[:,None],1e-10)
 return enc(np.c_[v,N].astype('<f4'))
groups={}
for k in parts:
 t=tri[(tri[:,0]>=part(k).start)&(tri[:,0]<part(k).stop)]
 groups[k]=enc(t.astype('<u2'))
page="""<!doctype html><html lang="zh-CN"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>阿闪 · 双肘加厚 14</title><style>
*{box-sizing:border-box}body{margin:0;background:#121c29;color:#edf3fa;font:15px system-ui,"Microsoft YaHei",sans-serif}main{height:100dvh;display:flex;flex-direction:column}header,footer{padding:15px 4vw;display:flex;gap:9px;align-items:center;flex-wrap:wrap}strong{font-size:19px;margin-right:auto}button,select{color:inherit;background:#293949;padding:9px 14px;border:none;border-radius:6px;font:inherit;cursor:pointer}button.on{color:#0a2428;background:#c9eb99}canvas{display:block;flex:1;min-height:0;width:100%;touch-action:none;cursor:grab;background:radial-gradient(ellipse at center,#425267,#1d2b3b 90%)}small{font-size:13px;color:#b7c9db}footer{justify-content:center}#info{margin-left:auto}</style>
<main><header><strong>02　阿闪　/　双肘 14</strong><select id="part"><option>完整上肢</option><option selected>肘部特写</option><option>手与手套</option><option>膝部与裤腿</option><option>全身</option></select><button id="swap">右侧</button><button id="both">左右对照</button><button id="old">13 上版</button><button class="on" id="now">14 加强版</button><button id="mesh">线框</button></header><canvas id="view"></canvas><footer><button data-dir="0">正面</button><button data-dir="-90">外侧</button><button data-dir="180">背面</button><button data-dir="90">内侧</button><button id="reset">复位</button><small id="info">拖动旋转　滚轮缩放　无骨骼动画</small></footer></main>
<script>
const data=[@@streams@@],parts=@@groups@@;
const $=id=>document.getElementById(id),canvas=$('view'),gl=canvas.getContext('webgl2',{alpha:true,antialias:true,preserveDrawingBuffer:true});
if(!gl){$('info').textContent='请使用支持 WebGL 2 的浏览器';throw Error('WebGL 2')}
const prog=gl.createProgram();
function add(t,s){const sh=gl.createShader(t);gl.shaderSource(sh,'#version 300 es\\n'+s);gl.compileShader(sh);if(!gl.getShaderParameter(sh,gl.COMPILE_STATUS))throw Error(gl.getShaderInfoLog(sh));gl.attachShader(prog,sh)}
add(gl.VERTEX_SHADER,`layout(location=0) in vec3 pos;layout(location=1) in vec3 norm;
uniform vec3 center;uniform vec2 scale;uniform vec2 angle;out vec3 N;
vec3 rot(vec3 p){vec2 c=cos(angle),s=sin(angle);vec3 q=vec3(c.x*p.x-s.x*p.z,p.y,s.x*p.x+c.x*p.z);return vec3(q.x,c.y*q.y-s.y*q.z,s.y*q.y+c.y*q.z);}
void main(){vec3 q=rot(pos-center);gl_Position=vec4(q.xy*scale,-q.z/250.,1.);N=rot(norm);}`);
add(gl.FRAGMENT_SHADER,`precision highp float;in vec3 N;out vec4 col;
void main(){vec3 n=normalize(N);if(n.z<0.)n=-n;float k=max(0.,dot(n,normalize(vec3(-.62,.72,.64))));float fill=max(0.,dot(n,normalize(vec3(.85,.12,.42))));float rim=pow(1.-abs(n.z),3.);col=vec4(vec3(.83,.79,.73)*(.40+.57*k+.15*fill)+rim*vec3(.11,.16,.18),1.);}`);
gl.linkProgram(prog);if(!gl.getProgramParameter(prog,gl.LINK_STATUS))throw Error(gl.getProgramInfoLog(prog));gl.useProgram(prog);gl.enable(gl.DEPTH_TEST);
function decode(d){return Uint8Array.from(atob(d),x=>x.charCodeAt(0))}
const buffers=data.map(s=>{let b=gl.createBuffer();gl.bindBuffer(gl.ARRAY_BUFFER,b);gl.bufferData(gl.ARRAY_BUFFER,decode(s),gl.STATIC_DRAW);return b});
let both=true;let element=gl.createBuffer(),side=-1,version=1,wire=false,yaw,pitch,zoom,count;
function reset(){yaw=side*1.57;pitch=0;zoom=1;update()}
function update(){
 let idx=$('part').selectedIndex,end=side<0?'_R':'_L',isHand=k=>['glove','thumb','middle','little','ringFinger','index','lamp_case','lamp_glass','cuff'].includes(k);
 let I=[];for(let [k,s] of Object.entries(parts)){let n=k.slice(0,-2);if(idx!==4&&(!k.endsWith(end)||![(n==='arm'||n==='shoulder_cap')||isHand(n),(n==='arm'||n==='shoulder_cap'),isHand(n),['trousers','sock','sneaker','laces','sole'].includes(n)][idx]))continue;
 let t=new Uint16Array(decode(s).buffer);for(let j=0;j<t.length;j+=3){let a=t[j],b=t[j+1],c=t[j+2];if(wire)I.push(a,b,b,c,c,a);else I.push(a,b,c)}}
 count=I.length;gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER,element);gl.bufferData(gl.ELEMENT_ARRAY_BUFFER,new Uint16Array(I),gl.STATIC_DRAW);gl.bindBuffer(gl.ARRAY_BUFFER,buffers[version]);for(let i=0;i<2;i++){gl.enableVertexAttribArray(i);gl.vertexAttribPointer(i,3,gl.FLOAT,false,24,i*12)}
 $('swap').textContent=side===-1?'右侧':'左侧';$('old').classList.toggle('on',!both&&!version);$('now').classList.toggle('on',!both&&!!version);$('both').classList.toggle('on',both);$('info').textContent=both?'左 13 上版　　 右 14 加强版　　同步旋转及缩放':'拖动旋转　滚轮缩放　无骨骼动画';$('mesh').classList.toggle('on',wire);draw()
}
function draw(){let d=Math.min(2,devicePixelRatio),w=canvas.width=canvas.clientWidth*d,h=canvas.height=canvas.clientHeight*d;gl.viewport(0,0,w,h);gl.disable(gl.SCISSOR_TEST);gl.clear(gl.COLOR_BUFFER_BIT|gl.DEPTH_BUFFER_BIT);const seq=both?[0,1]:[version];w=Math.floor(w/seq.length);for(let i=0;i<seq.length;i++){const vi=seq[i];gl.viewport(w*i,0,w,h);gl.bindBuffer(gl.ARRAY_BUFFER,buffers[vi]);for(let m=0;m<2;m++)gl.vertexAttribPointer(m,3,gl.FLOAT,false,24,m*12);let [x,y,z,r,width]=[[30,105,2,41,23],[27,108,0,19,10.7],[38,76,1,13,11],[13,54,0,26,18],[0,87,0,94,57]][$('part').selectedIndex];
 gl.enable(gl.SCISSOR_TEST);gl.scissor(i*w,0,w,h);r=Math.max(r,width*h/w)/zoom;let u=n=>gl.getUniformLocation(prog,n);gl.uniform3f(u('center'),x*side,y,z);gl.uniform2f(u('scale'),h/(r*w),1/r);gl.uniform2f(u('angle'),yaw,pitch);gl.drawElements(wire?gl.LINES:gl.TRIANGLES,count,gl.UNSIGNED_SHORT,0)}}
$('part').onchange=reset;$('reset').onclick=reset;$('both').onclick=()=>{both=!both;update()};$('old').onclick=()=>{both=false;version=0;update()};$('now').onclick=()=>{both=false;version=1;update()};$('swap').onclick=()=>{side*=-1;yaw*=-1;update()};$('mesh').onclick=()=>{wire=!wire;update()};
for(let b of document.querySelectorAll('[data-dir]'))b.onclick=()=>{yaw=-side*Number(b.dataset.dir)*Math.PI/180;pitch=0;draw()};
canvas.onpointerdown=e=>canvas.setPointerCapture(e.pointerId);canvas.onpointermove=e=>{if(canvas.hasPointerCapture(e.pointerId)){yaw-=e.movementX*.009;pitch=Math.max(-1.55,Math.min(1.55,pitch+e.movementY*.009));draw()}};canvas.onwheel=e=>{e.preventDefault();zoom=Math.max(.45,Math.min(5,zoom*Math.exp(-e.deltaY*.001)));draw()};window.onresize=draw;reset()
</script></html>""".replace('@@streams@@',json.dumps(stream(old))+','+json.dumps(stream(new))).replace('@@groups@@',json.dumps(groups))
(H/'Elbows.html').write_text(page,encoding='utf8')
