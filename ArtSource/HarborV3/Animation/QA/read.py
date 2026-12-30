from pathlib import Path as P
import docx,pypdf,zipfile,json,sys,hashlib
from PIL import Image,ImageDraw
import io
T=P(sys.argv[1])
doc=next(P('Docs').glob('*V3_*.docx'))
d=docx.Document(doc)
out=[];tabs=[]
for el in d.element.body:
 if el.tag.endswith('}p'):
  s=docx.text.paragraph.Paragraph(el,d).text
  if s:out.append(s)
 if el.tag.endswith('}tbl'):
  tab=docx.table.Table(el,d)
  rows=[[c.text.strip() for c in row.cells] for row in tab.rows]
  out+=['T%d.%d '%(len(tabs),i)+'|'.join(r) for i,r in enumerate(rows)]
  tabs.append(rows)
pdf=pypdf.PdfReader(doc.with_suffix('.pdf'));pages=[p.extract_text() for p in pdf.pages]
(T/'pdf.txt').write_text('\n'.join(pages),encoding='utf8')
(T/'raw.txt').write_text('\n'.join(out),encoding='utf8')
(T/'tabs.json').write_text(json.dumps(tabs,ensure_ascii=False),encoding='utf8')
print(len(out),len(tabs),len(pages),len(d.inline_shapes))
z=zipfile.ZipFile(next(P('Docs').glob('*动作*V3.zip')))
media={hashlib.sha256(x.blob).digest() for x in d.part.related_parts.values() if 'image' in x.content_type}
pics=[n for n in z.namelist() if n.lower().endswith(('.png','.jpg','.jpeg','.webp'))]
print(len(pics),pics[:5])
sheet=Image.new('RGB',(960,150*((len(pics)+4)//5)),'white')
match=0
for i,n in enumerate(pics):
 b=z.read(n);match+=hashlib.sha256(b).digest() in media
 im=Image.open(io.BytesIO(b));im.thumbnail((190,134));x=i%5*192;y=i//5*150;sheet.paste(im,(x,y));ImageDraw.Draw(sheet).text((x,y+132),str(i),fill='black')
sheet.save(T/'s.jpg');print('match',match)

