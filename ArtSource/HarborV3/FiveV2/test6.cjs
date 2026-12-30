const {chromium}=require('playwright'),path=require('path'),fs=require('fs');
(async()=>{
const b=await chromium.launch({channel:'chrome',headless:true,args:['--enable-unsafe-swiftshader']})
try{
let p=await b.newPage({viewport:{width:1320,height:950}});p.on('pageerror',e=>console.log('ERROR',e.message));p.on('console',m=>{if(m.type()==='error')console.log(m.text().slice(0,160))})
await p.goto('file:///'+path.join(__dirname,'ReviewV2.html').replaceAll('\\','/'))
let out=path.join(__dirname,process.argv[2]);fs.mkdirSync(out)
for(let i of [3,0,1,4,5,2,6,7,8,9,10,11]){
 await p.locator('nav button').nth(i).click()
 if([0,1,3,4,5].includes(i))await p.waitForFunction(()=>document.querySelector('#badge').textContent.includes('网格'),null,{timeout:9000})
 console.log(i,await p.locator('#count').innerText(),await p.locator('#badge').innerText())
 if([0,1,3,4,5].includes(i)){
 await p.evaluate(()=>seek(m.at[0]+2))
 await p.locator('article').screenshot({path:path.join(out,'FX'+i+'.png')})
 await p.click('#fx');await p.click('#fx')}
 const sheet=await p.evaluate(()=>{
 const target=document.createElement('canvas'),dc=target.getContext('2d'),src=roles[id]?$('stage'):$('lines')
 target.width=1800;target.height=130*Math.ceil(book[id].length/10);dc.fillStyle='#dbe2e5';dc.fillRect(0,0,target.width,target.height);dc.font='13px Microsoft YaHei';dc.fillStyle='#1d323c'
 for(let j=0;j<book[id].length;j++){
  m=book[id][j];f=m.at[0]||Math.ceil(m.total/2);draw()
  let x=j%10*180,y=Math.floor(j/10)*130;dc.drawImage(src,x,y,180,98);dc.fillText(m.id+' '+m.name+'  F'+f,x+5,y+116)
 }
 if(gl&&gl.getError())throw Error('gl')
 select(book[id].find(m=>m.id==='38')||book[id][0]);return target.toDataURL('image/jpeg',.9).split(',')[1]
})
 fs.writeFileSync(path.join(out,i+'.jpg'),Buffer.from(sheet,'base64'))
 if(i===3)await p.screenshot({path:path.join(out,'screen.png')})
 if(i===3){for(let code of ['反环','绕身']){await p.fill('#find',code);await p.locator('#list button').first().click();await p.locator('#marks button').last().click();await p.locator('article').screenshot({path:path.join(out,code+'.png')})}}
 await p.click('#mirror');await p.click('#next');await p.click('#prev');await p.click('#mirror');await p.click('#play');await p.waitForTimeout(120);await p.click('#play')
}
}finally{await b.close()}
})().catch(e=>{console.log(e.message);process.exitCode=1})


