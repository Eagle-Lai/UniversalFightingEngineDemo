from pathlib import Path
W=Path(__file__).resolve().parent
def edit(src,dst,ops):
 text=(W/src).read_text('utf8')
 for a,b in ops:
  assert a in text,a
  text=text.replace(a,b)
 with (W/dst).open('x',encoding='utf8') as f:f.write(text)
b=[('Bake04','Bake05')];t=[('Tracks04','Tracks05')]
edit('readback4.py','readback5.py',b)
edit('stage.py','stage5.py',b)
edit('clean3.py','clean5.py',b+t)
edit('review.py','review5.py',b+t+[('page.txt','page5.txt')])
edit('FiveImportV2.cs','Import05.cs',[('UnityMotion03','UnityMotion05')])
edit('test3.cjs','test5.cjs',[('FiveV2.html','HarborFive.html')])
edit('page.txt','page5.txt',[('index.csv','Review05.csv'),('href="ledger.csv"','href="ledger.csv"'),("el.src='Web04/","el.src='Web05/"),("paths[i]+'.fbx'","paths[i].replace('Bake05/','UnityMotion05/')+'.fbx'"),("let r=roles[i];","$('all').href='Browser05/'+i+'.jpg';let r=roles[i];"),('<a id=ma>', '<a id=all>缩略总图</a><a id=ma>'),("['Views03','Stress04','Keys02']","['Views03','Stress04','Keys02','Last01']"),("'首批动作局部时点'","'首批动作局部时点','88 终结技 · 六次接触与起收'"),('源文件</a>','源文件</a>')])
edit('offline.py','offline5.py',[('Review.html','Review05.html'),('FiveV2.html','HarborFive.html')])
