import numpy as np,json,pathlib,collections
W=pathlib.Path(__file__).parent
roles={0:'ChenZhong',1:'LuShu',3:'FeiZhe',4:'ZhuoYa',5:'TaoXi'}
def read(i):
 d=json.loads((W/(roles[i]+'.json')).read_text())
 p=np.array(d['points']);h=d['height'];m=list(range(len(p)))
 def root(a):
  while m[a]!=a:a=m[a]
  return a
 group=collections.defaultdict(list);faces=[];uv=[];s=0
 for n in d['counts']:
  f=d['faces'][s:s+n];faces.append(f);uv.append(d['uvId'][s:s+n]);s+=n
  for b in f:m[root(b)]=root(f[0])
 for j,f in enumerate(faces):group[root(f[0])].append(j)
 parts=[]
 for g in group.values():
  v=sorted({k for j in g for k in faces[j]});x=p[v];lo=x.min(0);hi=x.max(0)
  b=collections.Counter(k for j in v for k,w in d['weights'][j] if w>.4)
  parts.append((v,g,(lo+hi)/2,hi-lo,b.most_common(1)[0][0] if b else 0))
 return d,p,faces,uv,parts
if __name__=='__main__':
 for i in roles:
  d,p,f,u,a=read(i)
  print(i,len(a))
  for j,(v,g,c,s,b) in sorted(enumerate(a),key=lambda x:-len(x[1][0])):
   if c[0]<-.1 or (len(v)<90 and c[1]<d['height']*.87):continue
   print(j,b,len(v),*map(round,c),'/',*map(round,s))
