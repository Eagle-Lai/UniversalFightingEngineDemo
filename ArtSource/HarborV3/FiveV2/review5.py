from parts import *
import base64,csv,sys
book=json.loads((W/'book.json').read_text('utf8'));names=['沉钟','炉叔','阿闪','绯折','琢牙','桃汐','缆山','听雨','逐鸥','墨潮','驰轮','双拍']
paths={};lines=[];tracks={}
for k,rows in book.items():
 i=int(k);path='Bake05/'+roles[i] if i in roles else 'Compatible01/'+next((W/'Compatible01').glob(k.zfill(2)+'_*.ma')).stem
 paths[k]=path
 raw=(W/'Tracks05'/(k.zfill(2)+'.bin')).read_bytes();tracks[k]=base64.b64encode(raw).decode()
 a=np.frombuffer(raw,'<i2').reshape(-1,19,3)/10;prev=np.fromfile(W/'Tracks03'/(k.zfill(2)+'.bin'),'<i2').reshape(-1,19,3)/10
 assert len(a)==sum(m['total']+1 for m in rows)
 if i in roles:
  low=json.loads((W/(path+'.before')).read_text());final=json.loads((W/(path+'.after')).read_text())
 for m in rows:
  t=m['start']-1;n=m['total'];code=m['id']
  assert np.array_equal(a[t+n-1],a[t+n])
  def delta(data):return np.linalg.norm(np.diff(data[t:t+n],axis=0),axis=2)
  d=delta(a);j,u=np.unravel_index(d.argmax(),d.shape)
  m.update(peak=round(float(d.max()),1),peakFrame=int(j+2),prev=round(float(delta(prev).max()),1),low=round(min(final[code]),5) if i in roles else None)
  lines.append([names[i],code,m['name'],m['start'],n,m['prev'],m['peak'],m['peakFrame'],int(u),min(low[code]) if i in roles else '',m['low'],0,'未测'])
with (W/(sys.argv[1]+'.csv')).open('x',encoding='utf-8-sig',newline='') as f:
 w=csv.writer(f);w.writerow('角色 编号 名称 起始 帧数 旧单帧最大位移cm 新单帧最大位移cm 末帧号 节点序号 校高前最低cm 校高后最低cm 末保护偏差mm UFE'.split());w.writerows(lines)
print(len(lines),sorted(lines,key=lambda l:-l[6])[:2],[(l[0],l[1],l[5],l[6]) for l in lines if l[1]=='19'])
html=(W/'page5.txt').read_text('utf8')
with (W/(sys.argv[1]+'.html')).open('x',encoding='utf8') as f:f.write(html.replace('DATAHERE',json.dumps([names,book,roles,paths,tracks],ensure_ascii=False,separators=(',',':'))))
