from pathlib import Path
import subprocess,json,re,csv
def read(f):return Path(f).read_text(encoding='utf-8-sig')
for f in ['archive20.py','Battle.html','index.html','deliver20.py']:
 s=read(f).replace('岚山','缆山').replace('preload=metadata','preload=auto poster="start20.jpg"')
 Path(f).write_text(s,encoding='utf8')
s=read('index.html')
a=json.loads(s.split('const data=')[1].split(';const $')[0])
assert len(a)==197 and all(Path(r['play']).exists() and Path(r['pic']).exists() for r in a)
subprocess.run(['ffmpeg','-v','error','-ss',str((a[45]['start']+.1)/30),'-i','Review20.mp4','-frames:v','1','-q:v','2','-y','start20.jpg'],check=True)
Path('check20.html').write_text(s.replace('pick(i);tick()',"""let test=0;v.onseeked=()=>{document.title='Test '+test+' '+r.id+' '+frame()+' '+v.videoWidth;if(test===0){test++;$('plus').click()}else if(test===1){test++;pick(196)}else if(test===2){test++;jump(r.n-1)}};pick(i);tick()"""),encoding='utf8')
for f in ['PlayFour.csv','Between.csv','Final20.csv','Readback197.csv']:
 rows=list(csv.reader(open(f,encoding='utf-8-sig')))
 if f=='PlayFour.csv':print('state',sum(int(x[2]) for x in rows))
 elif f=='Between.csv':print('mid',sum(float(x[2])+float(x[3]) for x in rows[1:]))
 else:print(f,max(float(x[4]) for x in rows[1:]))

