from pathlib import Path
import json,sys,numpy as np,csv
T=Path(sys.argv[1]); A=Path('ArtSource/HarborV3/Animation')
hdr=['资源键','前帧','后帧','骨点','单帧位移cm','实际骨盆最大位移cm','分类','判断依据']
rows=[];loops=[];comparisons=[]
for n in range(6,12):
 j=list(json.loads(next(A.parent.glob('Rigging/%02d_*/skeleton.json'%n)).read_bytes()))
 for v in ('r4','rec5'):
  d=T/(v+'-'+str(n));w=np.load(d/'world.npy')
  for r in json.loads((d/'clips.json').read_bytes())['rows']:
   a=r['start']-1;k=r['key'];seg=w[a:a+r['total']+1];dif=np.linalg.norm(np.diff(seg,axis=0),axis=2)
   fi,bi=np.unravel_index(dif.argmax(),dif.shape);b=j[bi]
   if r['id'] in ['AS00','AS01','BS00','BS01','AS02','BS02','AS03','BS03','S20','S21']:
    loops.append([k,round(float(np.linalg.norm(seg[0]-seg[-1],axis=1).max()),5)])
   if dif.max()<=55:continue
   if b=='root':category='受投根节点';note='旋转基点与骨盆不同，复核翻身轨迹'
   elif b.startswith(('ankle','toe','knee','elbow','wrist','index','middle','thumb','ring','little','palm')):category='肢体';note='检查关节折返、肘膝朝向和回收速度'
   else:category='装备';note='检查末梢与身体的相对速度及穿插'
   rows.append([k,fi+1,fi+2,b,round(float(dif.max()),3),round(float(dif[:,j.index('pelvis')].max()),3),category,note])
import collections
print(len(rows),collections.Counter(r[-2] for r in rows),sorted(loops,key=lambda r:-r[1])[:3])
for name,items in [('位移复查',[hdr]+rows),('循环边界',[['资源键','两端骨点最大距离cm']]+loops)]:
 with (A/'QA'/(name+'.csv')).open('w',newline='',encoding='utf-8-sig') as f:csv.writer(f).writerows(items)
