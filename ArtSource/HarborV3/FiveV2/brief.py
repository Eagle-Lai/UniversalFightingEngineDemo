from pathlib import Path
import os,json,zipfile,re,hashlib,csv,docx,pypdfium2 as pdf
R=Path(os.environ['REFV2']);W=Path(__file__).parent
D=docx.Document(next(R.glob('*偏*.docx')))
P=pdf.PdfDocument(next(R.glob('*偏*.pdf')))
pages=[]
for p in P:
 t=p.get_textpage();pages.append(t.get_text_bounded());t.close();p.close()
assert len(pages)==92
T=[[[c.text for c in row.cells] for row in t.rows] for t in D.tables]
frames=json.loads(next(R.glob('*偏*.json')).read_text('utf-8-sig'))
with zipfile.ZipFile(next(R.glob('*V2.zip'))) as z:
 hashes={hashlib.sha256(z.read(n)).hexdigest() for n in z.namelist() if n.endswith('.png')}
 for row in frames:assert hashlib.sha256((R/'V2图册'/row[-1]).read_bytes()).hexdigest() in hashes
b={'pages':pages,'tables':T,'frames':frames,'notes':[(R/f).read_text('utf-8-sig') for f in ['六人.txt','图版说明.txt']]}
with (W/'source.json').open('x',encoding='utf8') as f:json.dump(b,f,ensure_ascii=False,indent=1)
ids=[0,1,3,4,5];out=[]
for i in ids:
 a=21*i
 moves=sum([t[1:] for t in T[a+10:a+15]],[])
 assert len(set(m[0] for m in moves))==106
 for m in moves:out.append([i,i,'入口',*m])
 for m in T[a+23][1:]:
  for j,k in enumerate(m[0].split(' / ')):out.append([i,i,'基础',k,m[1],'',m[2],'','',m[3+j]])
 for j,(n,d) in enumerate(re.findall(r'(\D+?)(\d+)',' '.join(m[1] for m in T[a+24][1:]))):
  out.append([i,i,'基础',f'S{j:02}',n.strip(),'',d])
 for m in T[a+9][1:]:
  for k in (2,4):out.append([i,i,'确认' if k==2 else '拆投',m[k][:3],m[k][4:],'',m[3] if k==2 else m[4].splitlines()[-1],'','',m[5]])
assert len(out)==810,len(out)
for v in range(12):
 for a in range(12):
  if v in ids or a in ids:
   for k in (21,22,51,52):out.append([v,a,'受投',f'V{a:02}C{k}'])
assert len(set((v,k) for v,_,_,k,*_ in out))==1190
with (W/'需求.csv').open('x',encoding='utf-8-sig',newline='') as f:
 c=csv.writer(f);c.writerow('执行者 发起者 分类 编号 招名 输入 帧 型伤 防差 说明'.split());c.writerows(out)
print(len(pages),len(T),len(frames),len(out),T[9][1],T[12][18],pages[91][:320])
