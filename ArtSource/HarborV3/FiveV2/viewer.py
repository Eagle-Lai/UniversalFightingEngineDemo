from pathlib import Path
W=Path(__file__).resolve().parent
s=(W/'HarborFive.html').read_text('utf8')
fx=(W/'effects.js').read_text('utf8').replace("m.raw!==0","m.damage?.length>0")
s=s.replace("choose(3);requestAnimationFrame(tick)",fx+"\nchoose(3);requestAnimationFrame(tick)").replace("ctx.clearRect(0,0,1200,648)","ctx.clearRect(0,0,1200,648);effects(t,c,s,shift)").replace('<button id=bones>','<button id=fx class=on>特效</button><button id=bones>').replace('受投仅显示受方，未校准双方接触。','特效为动作时点示意，未连接命中判定。受投仅显示受方。').replace('href="ledger.csv"','href="ledger.csv"').replace('<a href="ledger.csv">','<a href="Report.md">验收记录</a><a href="ledger.csv">')
with (W/'ReviewV2.html').open('x',encoding='utf8') as f:f.write(s)
t=(W/'test5.cjs').read_text('utf8').replace('HarborFive.html','ReviewV2.html').replace(" const sheet=await p.evaluate", """ if([0,1,3,4,5].includes(i)){
 await p.evaluate(()=>seek(m.at[0]+2))
 await p.locator('article').screenshot({path:path.join(out,'FX'+i+'.png')})
 await p.click('#fx');await p.click('#fx')}
 const sheet=await p.evaluate""")
with (W/'test6.cjs').open('x') as f:f.write(t)
