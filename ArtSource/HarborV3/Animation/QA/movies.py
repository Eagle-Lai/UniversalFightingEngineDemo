from pathlib import Path
import sys,csv,subprocess,json
T=Path(sys.argv[1]); D=T/'movie'
A=Path('ArtSource/HarborV3/Animation')
data={r['key']:r for p in A.glob('*/clips.json') for r in json.loads(p.read_bytes())['rows']}
people={k[:2]:r['who'] for k,r in data.items() if 'who' in r}
flags={x[0]:x for x in list(csv.reader((A/'QA/位移复查.csv').open(encoding='utf-8-sig')))[1:]}
cuts=[line.split('|') for line in (D/'cuts.txt').read_text(encoding='utf-8-sig').splitlines()]
assert len(cuts)==67 and len(list(D.glob('*.jpg')))==int(cuts[-1][1])
def fmt(t):
 t=round(t*100)
 return f'0:{t//6000:02}:{t//100%60:02}.{t%100:02}'
def movie(mode,fps,title):
 script="""[Script Info]
ScriptType: v4.00+
PlayResX: 960
PlayResY: 720
[V4+ Styles]
Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding
Style: Name,Microsoft YaHei,28,&H00F1F4F6,&H0000FFFF,&H00000000,&H00000000,1,0,0,0,100,100,0,0,1,0,0,7,25,25,7,1
Style: Detail,Microsoft YaHei,19,&H00CDE9A0,&H0000FFFF,&H00000000,&H00000000,0,0,0,0,100,100,0,0,1,0,0,7,25,25,46,1
Style: Time,Consolas,27,&H006BCBFF,&H0000FFFF,&H00000000,&H00000000,1,0,0,0,100,100,0,0,1,0,0,9,26,26,20,1
[Events]
Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text
"""
 begin=None
 for a,b,f,key,name,group in cuts:
  if group!=mode:continue
  a,b,f=map(int,(a,b,f))
  if begin is None:begin=a
  x=a-begin;y=b-begin
  label=people[key[:2]]+'   /   '+key.split('_')[-1]+'   '+name
  sub=f'Unity Play   ·   {fps/60:g} 倍速   ·   '
  if group=='main':sub+='标注帧   '+ ' / '.join(str(t) for t in data[key]['at'])
  else:
   _,lo,hi,bone,dist,pelvis,tag,note=flags[key]
   sub+=f'{tag}  {bone}    F{lo} → F{hi}    {dist} cm'
  for style,txt in [('Name',label),('Detail',sub)]:script+=f'Dialogue: 0,{fmt(x/fps)},{fmt(y/fps)},{style},,0,0,0,,{txt}\n'
  for j in range(x,y):
   t=f+j-x;accent='*  ' if t in data[key]['at'] else ''
   script+=f'Dialogue: 0,{fmt(j/fps)},{fmt((j+1)/fps)},Time,,0,0,0,,{accent}F{t:02} / {data[key]["total"]:02}\n'
 (D/(title+'.ass')).write_text(script,encoding='utf-8-sig')
 subprocess.run(['ffmpeg','-nostdin','-v','error','-n','-framerate',str(fps),'-start_number',str(begin),'-i','%05d.jpg','-frames:v',str(y),'-vf',f'pad=960:720:0:80:color=0x142131,ass={title}.ass,format=yuv420p','-c:v','libx264','-threads','4','-crf','16','-movflags','+faststart','../'+title+'.mp4'],check=True,cwd=D)
 print(title,begin,y)
movie('main',15,'signature')
movie('main',60,'speed')
movie('detail',6,'watch')
