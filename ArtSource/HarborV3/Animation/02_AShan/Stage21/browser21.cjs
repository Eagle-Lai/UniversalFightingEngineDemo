const p=require("child_process").spawn('C:/Program Files/Google/Chrome/Application/chrome.exe',['--headless','--remote-debugging-pipe','--no-first-run','--disable-background-networking','--user-data-dir=D:/UniversalFightingEngineDemo/Temp/AShan21Preview'],{windowsHide:true,stdio:['ignore','ignore','ignore','pipe','pipe']})
let buf='',n=0,callbacks={},sessionId
p.stdio[4].setEncoding('utf8').on('data',s=>{let a=(buf+s).split('\0');buf=a.pop();for(let r of a){let m=JSON.parse(r);if(m.id) callbacks[m.id](m.result)}})
const send=(method,params={})=>new Promise(cb=>{callbacks[++n]=cb;p.stdio[3].write(JSON.stringify({id:n,method,params,sessionId})+'\0')})
const wait=ms=>new Promise(r=>setTimeout(r,ms))
;(async()=>{let {targetId}=await send('Target.createTarget',{url:require('url').pathToFileURL(process.cwd()+'/index.html').href});sessionId=(await send('Target.attachToTarget',{targetId,flatten:true})).sessionId
await send('Emulation.setDeviceMetricsOverride',{width:1280,height:1024,deviceScaleFactor:1,mobile:false})
for(let expression of ['0', "document.getElementById('plus').click()", "pick(196)",'jump(r.n-1)',"pick(0,true)"]){
await send('Runtime.evaluate',{expression});await wait(580);console.log((await send('Runtime.evaluate',{expression:'[r.id,frame(),v.readyState,v.videoWidth,v.paused]',returnByValue:true})).result.value)
if(expression==='0')require('fs').writeFileSync('Page.png',Buffer.from((await send('Page.captureScreenshot')).data,'base64'))}
sessionId=undefined;await send('Browser.close')})()

