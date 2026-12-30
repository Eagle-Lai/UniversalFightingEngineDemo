from view18 import *
from html import escape
folder=D/'review';folder.mkdir(exist_ok=True)
html=['<meta charset=utf-8><title>阿闪 · 197 段关节复查</title><style>body{background:#13202c;color:#edf5fb;max-width:1120px;margin:auto;font:16px system-ui}h2{margin:30px 0 6px}img{width:100%}input{padding:10px;width:60%}header{position:sticky;top:0;background:#13202c;padding:10px}small{color:#b6d5ef}</style><header><b>阿闪 20　</b><input placeholder="按编号或招式名查找" oninput="document.querySelectorAll(\'section\').forEach(e=>e.hidden=!e.innerText.toLowerCase().includes(this.value.toLowerCase()))"><p>左肘　／　右肘　／　左膝　／　右膝　·　各取最深屈曲帧，四图时间可不同</p></header>']
A=np.load('Final22.npz');B=np.load('Before/Final21.npz');labels=A['labels'].tolist();assert labels==B['labels'].tolist()
writer=csv.writer(open('Review197.csv','w',encoding='utf-8-sig',newline=''))
writer.writerow(['编号','招式','帧数']+[k+x for k in ['左肘','右肘','左膝','右膝']for x in ['深屈帧','夹角变化度','旧最短比','新最短比','旧最长比','新最长比']])
cache=[a['metrics'] for a in [B,A]]
for i,r in enumerate(rows):
 ts=np.arange(r['start'],r['start']+r['total']);line=[r['id'],r['name'],len(ts)]
 pic=Image.new('RGB',(1152,288))
 for j in range(4):
  leg=j>=2;s=['_L','_R'][j%2]
  a,b,c=[pos[ts,names.index(k+s)]for k in (['hip','knee','ankle'] if leg else ['shoulder','elbow','wrist'])]
  length=lambda x:np.linalg.norm(x,axis=1)
  angles=np.degrees(np.arccos(np.clip(((b-a)*(c-b)).sum(1)/length(b-a)/length(c-b),-1,1)))
  t=ts[np.argmax(angles)];f=t-ts[0]+1;update(skin(t));im=shot(t,s,leg)
  ImageDraw.Draw(im).text((6,6),('Knee' if leg else 'Elbow')+s+'  F'+str(f)+'  '+str(round(angles.max()))+' deg',fill='white')
  pic.paste(im,(288*j,0))
  ids=np.array([q for q,x in enumerate(labels) if x.startswith(('trousers' if leg else 'arm')+s) and x.endswith('.min')])
  line.extend([f,round(angles.max(),2)]+[round(float(fn(arr[ts][:,ids+k])),5) for k,fn in enumerate([np.min,np.max]) for arr in cache])
 writer.writerow(line)
 name='%03d.jpg'%i;pic.save(folder/name,quality=94)
 html.append('<section><h2>'+escape(r['id']+'　'+r['name'])+' <small> · '+str(len(ts))+' 帧</small></h2><img loading=lazy src="review/'+name+'"></section>')
 if i%49==0:sheet=Image.new('RGB',(7*168,7*54))
 tile=pic.resize((168,42));x=i%49%7*168;y=i%49//7*54;sheet.paste(tile,(x,y+12));ImageDraw.Draw(sheet).text((x,y),r['id'],fill='white')
 if i%49==48 or i==196:sheet.save('sheet%d.jpg'%(i//49),quality=95)
Path('Review197.html').write_text(''.join(html),encoding='utf8')
print(len(rows))




