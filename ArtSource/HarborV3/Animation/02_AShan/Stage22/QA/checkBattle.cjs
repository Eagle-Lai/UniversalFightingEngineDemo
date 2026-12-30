const p=require("child_process").spawn('C:/Program Files/Google/Chrome/Application/chrome.exe',['--headless','--remote-debugging-pipe','--no-first-run','--disable-background-networking','--user-data-dir=D:/UniversalFightingEngineDemo/Temp/AShan22Preview'],{windowsHide:true,stdio:['ignore','ignore','ignore','pipe','pipe']})
let buf='',n=0,callbacks={},sessionId
p.stdio[4].setEncoding('utf8').on('data',s=>{let a=(buf+s).split('\0');buf=a.pop();for(let r of a){let m=JSON.parse(r);if(m.id) callbacks[m.id](m.result)}})
const send=(method,params={})=>new Promise(cb=>{callbacks[++n]=cb;p.stdio[3].write(JSON.stringify({id:n,method,params,sessionId})+'\0')})
const wait=ms=>new Promise(r=>setTimeout(r,ms))
;(async()=>{let {targetId}=await send('Target.createTarget',{url:require('url').pathToFileURL(process.cwd()+'/Battle.html').href});sessionId=(await send('Target.attachToTarget',{targetId,flatten:true})).sessionId
await send('Emulation.setDeviceMetricsOverride',{width:1280,height:1024,deviceScaleFactor:1,mobile:false})
await wait(650)
for(const expression of ['Array.from(document.querySelectorAll("tbody"),b=>b.rows.length)','Array.from(document.images).filter(x=>!x.complete||!x.naturalWidth).length','(()=>{let x=document.querySelector("input");x.value="B10-B11-24-B38-70-83";x.dispatchEvent(new Event("input"));return document.querySelectorAll("tbody tr:not([hidden])").length})()'])console.log((await send('Runtime.evaluate',{expression,returnByValue:true})).result.value)
sessionId=undefined;await send('Browser.close')})()
