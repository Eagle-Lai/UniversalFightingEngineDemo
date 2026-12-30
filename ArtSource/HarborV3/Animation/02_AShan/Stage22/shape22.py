from pathlib import Path
s=Path('final20.py').read_text(encoding='utf-8-sig').split('# 86, frame')[0].replace('Final19','Final21')
a=s.index(' if arm:');b=s.index(' t=tri',a)
s=s[:a]+""" if arm:
  back=np.clip(-z/4.3,0,1);f=np.clip(z/4.1,0,1)
  lateral=np.clip(abs(x)/4.2,0,1)
  outer=np.tanh(x/2)
  # The triceps flattens before its insertion. The medial and lateral epicondyles differ.
  p+=((.054*G(-.8-.25*x,2.0)-.043*G(2.7,2.3)+.045*G(7+.3*x,3.9))*x*lateral)[:,None]*lat
  p[:,2]+=back**2*(.28*G(-3.5,1.9)-.25*G(.2,2.5)*np.exp(-((x-.7)/2.3)**2)+.17*G(4.1,3)) +f*(.44*G(-7,3.9)-.23*G(-.8+.22*x,1.5)+.28*G(5,4.3))
  p[:,2]+=outer*lateral*.22*G(-2.3,2)
  p[:,1]+=.24*back*G(1,2.8)
 else:
  f=np.clip((z-1)/7,0,1);f[1176:1388]=0
  patella=np.exp(-((x+.3)/4.3)**4)
  p[:,2]+=f*(patella*(.70*G(-.65,3.4)-.42*G(3.9,1.5))-.4*G(-5.3,1.6)+.24*G(6.2,2.3))
  p+=((.095*G(-1.8-.19*x,2.2)-.08*G(4.2,2.5))*x*f)[:,None]*lat
  p[:,2]+=f*(1-patella)*(.47*G(-6-.44*x,1.4)-.34*G(-4-.44*x,1.6)+.38*G(6+.35*x,1.6))
""" + s[b:]
s=s.replace('lo=max(min(float(rec[u]),float(rec[u+6])) for u in [j0,j0+1])','lo=min(float(rec[j0+1]),float(rec[j0+7]))').replace('lo+.012','lo+(.055 if lo<.5 else .013)').replace('hi-(.026 if r["id"]=="86" else .004)','hi-(.072 if hi>1.67 else .012)').replace('-.04,np.minimum(.04','-.079,np.minimum(.079').replace('range(130)','range(192)').replace('step<120','step<172')
s=s.replace(" t=tri"," if not arm:p[:]=orig[part(k)]+.52*(p-orig[part(k)])\n t=tri").replace(".055 if lo<.5 else .013",".024 if lo<.5 else .009").replace(".072 if hi>1.67 else .012",".025 if hi>1.67 else .009").replace("for tt in set([","for tt in set([*([int(x) for x in np.argsort(sl[:,mi].min(1))[:4]] if not arm else []),*([int(x) for x in np.argsort(-sl[:,np.array(mi)+1].max(1))[:4]] if not arm else []),").replace("-.079,np.minimum(.079","-.028,np.minimum(.028").replace("-.61*G","-.46*G")
exec(s+"\nnp.save('sculpt18.npy',v);json.dump(W,open('weights18.json','w'))")
