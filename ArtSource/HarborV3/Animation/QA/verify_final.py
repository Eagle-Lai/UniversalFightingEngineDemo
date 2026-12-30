from pathlib import Path
import json,sys,csv,hashlib,shutil,os,collections
A=Path("ArtSource/HarborV3/Animation")
U=Path("Assets/New_Model/HarborV3/Animation")
T=Path(sys.argv[1]);D=A;Q=A/'QA'/'精修';Q.mkdir(exist_ok=True)
def read(p):return p.read_text(encoding='utf-8-sig')
def write(name,header,rows):
 with (Q/(name+'.csv')).open('w',encoding='utf-8-sig',newline='') as fp:
  w=csv.writer(fp);w.writerow(header.split());w.writerows(rows)
import collections
def table(p):return list(csv.DictReader(read(p).splitlines()))
def latest(name):
 rows=table(T/('foot/'+name if name!='sole.csv' else name))
 new=table(T/'spring'/name)
 changed={r['key'] for r in new}
 assert changed=={'10_ChiLun_35','10_ChiLun_87'}
 assert sum(r['key'] in changed for r in rows)==len(new)
 return [r for r in rows if r['key'] not in changed]+new
y=latest('play.csv')
play=collections.defaultdict(list)
for r in y:play[r['key']].append(r)
x=table(T/'finalLive/play.csv')
live={(r['key'],r['side'],r['frame']):r for r in x}
diff=collections.defaultdict(float)
for r in y:
 q=live.get((r['key'],r['side'],r['frame']))
 if q:diff[r['key']]=max(diff[r['key']],max(abs(float(q[c])-float(r[c]))*100 for c in list(q)[3:-1]))
print(len(y),len(x),len(diff),sorted(diff.items(),key=lambda z:-z[1])[:4])
print('lowest',sorted([(round(float(r['minY'])*100,4),r['key'],r['frame']) for r in y if r['side']=='0'])[:10])
print('images',sum(len(list((T/z).glob('*.jpg'))) for z in ('cycleEast','cycleWest')))
print('routes',len(table(T/'finalLive/routes.csv')))

loops=[]; hashes=[]; strokes=[]
import numpy as np
flags={l[0]:l for l in list(csv.reader(read(A/'QA/位移复查.csv').splitlines()))[1:]}
rows=[]
for i in range(6,12):
 j=list(json.loads(next((T/'Rigging').glob('%02d_*/skeleton.json'%i)).read_bytes()))
 for k in ('am','av'):
  d=T/((('dv' if i in [6,7,10,11] else 'bv') if k=='av' else 'fm' if i in (6,9,10) else 'em')+str(i))
  if not (d/'world.npy').exists():continue
  w=np.load(d/'world.npy')
  for r in json.loads((d/'clips.json').read_bytes())['rows']:
   a=r['start']-1;key=r['key'];seg=w[a:a+r['total']+1];dif=np.linalg.norm(np.diff(seg,axis=0),axis=2)
   fi,bi=np.unravel_index(dif.argmax(),dif.shape);b=j[bi];fl=flags.get(key)
   if r['id'] in ['AS00','BS00','AS01','BS01','AS02','BS02','AS03','BS03','S20','S21']:
    loops.append([key,np.linalg.norm(seg[0]-seg[-1],axis=1).max(),np.linalg.norm(seg[1]-seg[0]-(seg[-1]-seg[-2]),axis=1).max()])
   for t in r['at']:
    sample=seg[t-1];strokes.append([key,t,*[' '.join('%.2f'%v for v in sample[j.index(n)]) for n in ['pelvis','palm_L','palm_R','ankle_L','ankle_R']]])
   rows.append([key,fi+1,b,round(float(dif.max()),3),round(float(dif[:,j.index('pelvis')].max()),3),fl[4] if fl else '',round(float(dif[int(fl[1])-1,j.index(fl[3])]),3) if fl else '',r['body']])

data={}
for p in A.glob('*/clips.json'):
 for r in json.loads(p.read_bytes())['rows']:
  assert r['key'] not in data;data[r['key']]=r
 assert p.read_bytes()==(U/(p.parent.name+'.json')).read_bytes()
 for nm,v in json.loads((p.parent/'readback.json').read_bytes()).items():
  f=p.parent/nm if nm.endswith('.ma') else U/(p.parent.name+'.fbx')
  hashes.append([str(f),hashlib.sha256(f.read_bytes()).hexdigest(),v['peakCM'],v['bone']])
assert len(data)==len(play)==len(rows)==1116
assert set(play)==set(data)
assert all(len(play[k])==4*r['total']+2 for k,r in data.items())
mapping=table(A/'映射.csv');assert len(mapping)==1584
assert all(data[m['资源']]['total']==int(m['逻辑帧']) for m in mapping)
routes=table(T/'finalLive/routes.csv')
assert len(routes)==332 and all(int(x['vertices'])>0 for x in routes)
for p in ['foot']:
 assert all(x in routes for x in table(T/p/'routes.csv'))
shots=collections.defaultdict(lambda:[[],[]])
for z in ['cycleWest','cycleEast']:
 for p in sorted((T/z).glob('*.jpg')):
  k,side,f=p.stem.rsplit('_',2);shots[k][int(side)].append([int(f),('spring' if (T/'spring'/p.name).exists() else 'marks' if (T/'marks'/p.name).exists() else 'foot' if (T/'foot'/p.name).exists() else z)+'/'+p.name])
boards=json.loads(read(T/'boards.json'))
for b in boards:assert all(b['f'] in dict(seq) for seq in shots[b['key']])
write('文件核对','文件 SHA256 读回误差cm 骨点',hashes)
write('循环','键 首尾差cm 首尾相邻速度向量差cm每帧',loops)
write('源时点','键 逻辑帧 骨盆XYZcm 左掌 右掌 左踝 右踝',strokes)
print('loops',max(x[1] for x in loops),max(x[2] for x in loops))
detail=collections.defaultdict(list)
for folder in ['foot']:
 for q in latest('detail.csv'):
  if q['side']=='0':detail[q['key']].append(q)
bykey={r[0]:r for r in rows}
summary=[];pairs=table(T/'springTake/pairs.csv')
quarter=collections.defaultdict(list)
for r in table(T/'springTake/quarter.csv'):quarter[r['key']].append(r)
comments=["顿地前让缆眼沿绞盘座引出，复查插锚时点","回收段维持缆眼与绞盘座的连续轨迹，分开检查外腿","横摆带动左指，分散上身转动和左臂伸展","双拳交叉下压时分开右膝弯曲与脚踝转角","后撤抡臂的左手末梢，检查胸椎领先于收拳","上掀起势的右手指端，检查转肩与右腕外摆","压顶前右肘极向外移，手腕前送避免贴肩翻转","击腰转击地时左肘极向外移，给前臂留屈伸空间","反拓过背后先移动骨盆再完成翻身，核对换边","压低伞面时分散开度和左臂转向","扫地末端让开合与扫回分开，复查伞缘","竖劈后分散左腕弹回行程","削踝前先降低手位再调伞骨方向","分散转伞和低扫段的左手位移","换向时调整骨盆过顶与回落的时间","冲出时跟随躯干检查头饰末端，分开看离地与落地","斜降开头左手跟随躯干，保留踢击时点","开翼时分散左手伸展，脚心仍按原时点出击","横向迫近时分散右踝旋转与足尖摆动","假提膝转下劈时调整右脚屈伸过渡","下压段处理右腿极向与脚尖朝向","反敲过背时将骨盆平移从旋转中分离","换舟时提前过肩，按原伤害帧落地","试距右掌与左手卷轴分别调整，避免卷端跟着指尖急收","泼墨前右手前伸并移开右肘极向，避免屈臂翻折","横轴拦截时分散卷端、手柄和胸部转动","下刺转落地时处理右手回收和转腰","旋筒时分散卷端旋转及胸部转向","消盘起势处理右手指端离开盘面的速度","出港越左肩后重排根节点下降，按落点换边","归坞换边时分散骨盆转动对左脚末端的影响","启动时分散摆臂，保持两脚滑行间距","肘击转轮沿压制时分散轮毂随腕转动","过头下砸时分散制动杆随左臂转动","斜膝起势处理左跟刹随脚踝的弧线","抬脚封挡时拆开两腿启动与左臂摆动","重压前肩时分散左腕与胸部旋转，杆尾仍有较大弧线","原地加档时调整左臂引动制动杆的节奏","抬肘排风时分散制动杆和左侧肩臂旋转","推轮换向前调整右肘极向，另修正起步脚","向上推举时调整右臂伸展与轮毂轨迹","连续推肘时分散左臂屈伸与制动杆回摆","下砸转回冲时处理右轮毂方向切换","扭轮前推时分散左臂和制动杆的摆动","灯背翻身时分散骨盆的侧移与下落","廊雨过背后按落地伤害帧安排根节点下降","点肩起势时调整左踝与膝盖的过渡","离船换边时提前越肩并分散落地前翻转","送风时分散骨盆过顶与下降，保留原落地时点"]
assert len(comments)==len(flags)
comments=dict(zip(flags,comments))
comparison=[]
for k,l in flags.items():
 x=bykey[k];r=data[k];q=quarter[k];pts=np.array([[float(t[c]) for c in 'xyz'] for t in q])*100
 peak=np.linalg.norm(np.diff(pts,axis=0),axis=1).max()
 note=comments[k]
 comparison.append([k,l[1],l[2],l[3],l[4],x[6],x[3],x[2],x[1],x[4],round(peak,3),r['body'],str(r['at']),note,'原阈值内，表面接触另审'])
 r['before']=l[4];r['after']=x[6];r['note']=note;r['target']=int(l[1]);r['bone']=l[3]
write('位移49','资源键 F1 F2 骨点 原位移cm 现位移cm 全片最大cm 最大骨点 最大前帧 骨盆峰值cm Unity四分之一帧峰值cm 设计动作 时点 修改 复测',comparison)
for k,r in data.items():
 z=play[k];d=detail[k];x=bykey[k];lo=min(z,key=lambda a:float(a['minY']))
 def slide(side):
  return round(max([0]+[abs(float(b[side+'Z'])-float(a[side+'Z']))*100 for a,b in zip(d,d[1:]) if max(float(a[side+'Y']),float(b[side+'Y']))<.14]),3)
 r.update(peak=x[3],joint=x[2],floor=round(100*float(lo['minY']),4),low=lo['frame'],shots=shots[k],slip=max(slide('left'),slide('right')))
 assert len(shots[k][0])==len(shots[k][1])>0
 summary.append([k,r.get('src','受投表 '+r['id'][1:]),r['name'],r['total'],str(r['at']),r.get('window',''),r.get('follow',''),len(z),len(shots[k][0])*2,x[3],x[2],x[1],r['floor'],r['low'],slide('left'),slide('right'),round(diff[k],6),'双向已采样，表演与接触待审'])
write('逐招','键 原稿 名称 时长 时点 取消条件 后招 副本样本 双向画面 最大步长cm 骨点 前帧 最低cm 最低帧 左低踝半帧纵移cm 右低踝半帧纵移cm 主副本最大差cm 状态',summary)
for name,source in [('配对','springTake/pairs'),('配对轨迹','springTake/path'),('连播','finalLive/routes'),('骨点','finalLive/probes'),('四分之一帧','springTake/quarter'),('控制器','springTake/states'),('UFE碰撞','ufe/collision'),('有效窗','ufe/chains')]:
 p=T/(source+'.csv')
 if p.exists():shutil.copy2(p,Q/(name+'.csv'))
print('checks',len(summary),len(comparison),len(strokes),len(loops),sum(x['slip']>10 for x in data.values()))
(T/'data.js').write_text('const data='+json.dumps(list(data.values()),ensure_ascii=False)+';const boards='+json.dumps(boards,ensure_ascii=False)+';const pairs='+json.dumps(pairs,ensure_ascii=False),encoding='utf8')

cuts=[l.split('|') for l in read(T/'baseline_cuts.txt').splitlines() if l.endswith('detail')]
with (T/'data.js').open('a',encoding='utf8') as fp:fp.write(';const cuts='+json.dumps([[(int(v[0])-int(cuts[0][0]))/6,v[3]] for v in cuts]))

print('height',min(float(r['minY']) for r in y if '.' not in r['frame'])*100,'low',max(abs(float(r['floorCM'])) for r in pairs))
print('state validation')
states=list(csv.reader(read(T/'springTake/states.csv').splitlines()))
assert len(states)==1116 and len({r[0] for r in states})==1116 and all(r[0]==r[3] for r in states)
chains=table(T/'ufe/chains.csv')
assert len(chains)==len(pairs)==288 and all(x['window']=='111' and x['hiddenHits']=='0' for x in chains)
print('max reach',max(min(float(q['palmLcm']),float(q['palmRcm'])) for q in pairs))
print('sweep',len(table(T/'ufe/collision.csv')))
print('max peak',max(r[3] for r in rows))
print('events',sum(len(r['at']) for r in data.values() if not r['id'].startswith('V')))
print('total frames',sum(r['total'] for r in data.values()))
print('targets',sum(1 for r in data.values() if len(r['id'])==2 and r['id'].isdigit() or len(r['id'])==3 and r['id'][0] in 'AB'))

sole=latest('sole.csv');prev=table(T/'soleBefore.csv')
assert len(sole)==len(prev)==4464
def peaks(xs):
 out=collections.defaultdict(float)
 for r in xs:out[r['key']]=max(out[r['key']],float(r['peakCM']))
 return out
before,after=peaks(prev),peaks(sole)
log=[]
for k in before:
 if before[k]<=10:continue
 log.append([k,data[k]['body'],before[k],after[k],data[k]['floor'],data[k]['low']])
assert len(log)==12
write('支撑修正','键 动作 修前贴地半帧峰值cm 修后贴地半帧峰值cm 全身最低cm 最低帧',log)
print('sole',max(before.values()),max(after.values()),max(x[3] for x in log))
for source,name in [('sole','靴底'),('soleBefore','靴底修前'),('ufe/eligibility','受投状态'),('ufe/localboxes','局部试框')]:
 if (T/(source+'.csv')).exists():shutil.copy2(T/(source+'.csv'),Q/(name+'.csv'))
write('靴底',' '.join(sole[0]),[list(r.values()) for r in sole])
for k in data:
 assert abs(diff[k])<.001
 assert data[k]['peak']<=55
assert len(quarter)==49 and all(len(v)==40 for v in quarter.values())
assert len(boards)==48
for row in pairs:
 for side in [0,1]:
  key=row['throw'].rsplit('_',1)
  path=T/'springTake'/(key[0]+'_C'+key[1]+'_'+str(int(row['receiver'][:2])-6)+'_'+str(side)+'.jpg')
  assert path.exists(),path
print('orientation',min(float(r['space']) for r in pairs),max(float(r['space']) for r in pairs))

trials=table(T/'ufe/eligibility.csv')
assert len(trials)==12960
for t in trials:
 start=data[t['throw']]['at'][0]
 ok=start<=int(t['frame'])<=start+2 and t['pose'] not in ('down','stun','jump')
 assert ok==(t['eligible']=='True')
 if ok:assert t['decision']==t['throw'][:-2]+('E' if t['pose'].startswith('tech') else 'C')+t['throw'][-2:]
 else:assert t['decision']=='none'
print('eligibility',len(trials))
assert len(table(T/'ufe/localboxes.csv'))==288
assert all(t['raw']=='False' and t['localFallback']=='True' for t in table(T/'ufe/localboxes.csv'))
print('confirmed local shell')

ma=table(T/'marks/play.csv')
assert len(set(r['key'] for r in ma))==6
oldmap={(r['key'],r['frame'],r['side']):r for r in y}
print('mark consistency',max(abs(float(r[col])-float(oldmap[r['key'],r['frame'],r['side']][col])) for r in ma for col in list(r for r in ma[0])[3:]))
print('cuts',len(cuts))
