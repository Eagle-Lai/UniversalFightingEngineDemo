from pathlib import Path
exec(Path(__file__).with_name('contact.py').read_text().split("out['hits']")[0])
for s in ['_L','_R']:
 for part,mid,rows,cols in [('arm',110,36,24),('trousers',47,42,28)]:
  n=part+s;i=names.index(n)
  tri=idx[n];tri=tri[tri.max(1)<b[i]+rows*cols]
  y=v[0,tri,1].mean(1);x=tri[y>mid+1];z=tri[y<mid-1]
  h=[hit(p[x],p[z]) for p in v];out[n]=h
  print(n,max(h),sum(j>0 for j in h),np.argmax(h)+1,flush=True)
json.dump(out,open(D/('V1/folds.json' if folder!=D else 'folds.json'),'w'))
