let showEffects=true
function effects(t,c,s,shift){
 if(!roles[id]||!showEffects||m.id.startsWith('V')||m.id.startsWith('S')||m.id.includes('S'))return
 function point(j,lag=0){
  const at=(t-Math.min(f-1,lag))*57+j*3
  return [600+flip*.25*(c*xyz[at]-s*(xyz[at+2]-shift*10)),567-.25*xyz[at+1]]
 }
 const base=['#f2bd56','#ff6822','','#ce1836','#058768','#129fdd'][id],hot=['#fff1bc','#ffda6d','','#ff9d96','#82ffda','#b7ffff'][id]
 const targets=[7,14,11,18],lead=targets.sort((j,k)=>xyz[t*57+3*k+2]-xyz[t*57+3*j+2])[0]
 let event=m.at.filter(v=>v<=f).pop(),age=f-event,channel=id===0&&m.id==='41',parry=id===5&&m.id==='41'&&f>=5&&f<=9
 if(!channel&&!parry&&!(age>=0&&age<9&&m.raw!==0)&&!m.kind.startsWith('弹'))return
 if(['移','势','拆投','投'].includes(m.kind))return
 let [x,y]=point(channel?2:parry?14:lead),u=channel?f/36:parry?(f-5)/5:age/9
 ctx.save();ctx.translate(x,y);ctx.scale(flip,1);ctx.lineCap='round';ctx.shadowBlur=12;ctx.shadowColor=base
 function path(coords,width,color,opacity){
  ctx.lineWidth=width;ctx.strokeStyle=color;ctx.globalAlpha=Math.min(1,Math.max(0,opacity));ctx.beginPath()
  coords.forEach(p=>ctx.lineTo(...p));ctx.stroke()
 }
 function oval(X,Y,a,b,rot,start,end,width,color,alpha){
  ctx.beginPath();ctx.ellipse(X,Y,a,b,rot,start,end);ctx.lineWidth=width;ctx.strokeStyle=color;ctx.globalAlpha=Math.max(0,Math.min(1,alpha));ctx.stroke()
 }
 if(m.kind.startsWith('弹')){
  for(const frame of m.at){let dt=f-frame;if(dt<0)continue
   const vel=id===0?(m.id==='35'?.065:.11):id===4?({'35':.06,'36':.10,'37':.15}[m.id]||.09):frame===m.at[0]?.07:.12
   let [a,b]=point(7,dt),X=(a-x)*flip-s*dt*vel*[202,190,0,177,196,168][id]*2.5,Y=b-y
   for(let r=1;r<=4;r++)oval(X,Y,15+r*4,7+r*2,dt*.2+r*.8,0,5.4,3,r%2?base:hot,.87)
   path([[X-49,Y],[X,Y]],5,hot,.54)
  }
 }else if(id===0){
  for(let k=0;k<3;k++){
   let r=channel?52+40*u-13*k:26+u*80-k*9
   oval(0,0,r,r*(channel?.29:.82),channel?-.22:0,.17+k*.3,5.95+k*.3,4-k, k===1?hot:base,channel?.27+.62*u:1-u)
  }
 }else if(id===1){
  for(let j=0;j<19;j++){
   let angle=(j*2.4+event)%6.28,L=15+u*(50+(j*31)%96),dx=Math.cos(angle),dy=Math.sin(angle)
   path([[dx*(L-16),dy*(L-16)+u*u*38],[dx*L,dy*L+u*u*38]],2+j%3,j%3?base:hot,1-u)
  }
 }else if(id===3){
  let lag=Math.min(f-1,5);for(let j=0;j<3;j++){
   let coords=[]
   for(let p=lag;p>=0;p--){let [a,b]=point(lead,p);coords.push([(a-x)*flip-j*p*2,b-y+j*5])}
   path(coords,7-j*2,j===1?hot:base,(1-u)*.83)
  }
  path([[-26,12],[19+u*28,-12],[6,7]],3,hot,1-u)
 }else if(id===4){
  for(let j=0;j<3;j++){
   let h=j*15-15,X=36*u
   path([[-38+X,h+62],[12+X,h],[30+X,h-46]],6,base,.85*(1-u))
   path([[-38+X,h+62],[12+X,h],[30+X,h-46]],2,hot,1-u)
  }
 }else if(id===5){
  for(let j=0;j<4;j++)oval(-4,j*3,32+u*52+j*8,12+j*6,-.75,u*3+j*.7,4.72+u*3+j*.7,4,j%2?base:hot,parry?.72:1-u)
 }
 ctx.restore()
}
$('fx').onclick=()=>{showEffects=!showEffects;$('fx').classList.toggle('on',showEffects);draw()}
