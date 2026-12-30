from view22 import *
import skin18 as mod
old=np.load('Before/sculpt18.npy');new=v.copy()
mod.weights=json.load(open('Before/weights18.json'));prev=mod.skinprep()
out=Path('Deep');out.mkdir(exist_ok=True)
font=ImageFont.truetype("C:/Windows/Fonts/msyh.ttc",18)
A=np.load('Final22.npz');labels=A['labels'];data=A['metrics']
html=['<!doctype html><meta charset=utf-8><title>极限屈膝</title><style>body{max-width:1180px;margin:3em auto;font:16px/1.7 Microsoft YaHei;background:#162230;color:#eef9ff}a{color:#8fffdc}img{max-width:100%}</style><a href="index.html">← 返回 197 段动作</a><h1>极限屈膝　/　同帧同侧对比</h1><p>左两列为压缩最重一帧，右两列为拉伸最重一帧。每组按 V21、V22 排列。数字为对应裤腿的网格极值，局部画面展示膝部轮廓。按 V22 压缩程度排序。</p>']
for row in sorted(list(csv.reader(open('trousers_QA.csv',encoding='utf-8-sig')))[1:],key=lambda q:float(q[4])):
 if float(row[4])>.51 and float(row[7])<1.66:continue
 pic=Image.new('RGB',(1152,334),'#101824');dr=ImageDraw.Draw(pic)
 for j,(f,fn,suffix) in enumerate([(int(row[5]),np.argmin,'.min'),(int(row[8]),np.argmax,'.max')]):
  t=frame(row[0],f);ids=[i for i,x in enumerate(labels) if x.startswith('trousers') and x.endswith(suffix)]
  side=labels[ids[fn(data[t,ids])]][8:10]
  for l,(base,weights0,file) in enumerate([(old,prev,'Before/Final21.npz'),(new,influences,'Final22.npz')]):
   v[:]=base;mod.influences=weights0;update(skin(t));im=shot(t,side,True)
   x=(2*j+l)*288;pic.paste(im,(x,46));val=np.load(file)['metrics'][t,[i for i in ids if side in labels[i]]];val=val[fn(val)]
   dr.text((x+10,10),f'V{21+l}   F{f}   {side[-1]}   {["压缩","拉伸"][j]}  {val:.3f}',font=font,fill=['#f6b789','#87ebd6'][l])
 pic.save(out/(row[0]+'.jpg'),quality=96)
 html.append('<h3>'+row[0]+'　'+row[1]+'</h3><img loading=lazy src="Deep/'+row[0]+'.jpg">')
Path('Deep.html').write_text(''.join(html),encoding='utf8');print(len(html)-1)

