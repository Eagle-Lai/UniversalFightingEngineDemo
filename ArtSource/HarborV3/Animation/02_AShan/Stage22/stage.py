from pathlib import Path
s=Path('final20.py').read_text(encoding='utf-8-sig').split('# 86, frame')[0].replace('Final19','Final20')
a=s.index(' if arm:');b=s.index(' t=tri',a)
s=s[:a]+""" if arm:
  back=np.clip(-z/4.3,0,1);f=np.clip(z/4.1,0,1)
  lateral=np.clip(abs(x)/4.2,0,1)
  # Broad triceps, asymmetric bony ridge, narrow tendon, forearm extensor belly.
  p+=((.105*G(-.9+.24*x,1.5)-.078*G(2.3,2.2)+.06*G(7,4)-.064*G(-4,2.6))*x*lateral)[:,None]*lat
  p[:,2]+=back**2*(.42*G(-3.1,2.3)-.61*G(.45,1.9)*np.exp(-(x/3.3)**2)+.34*G(4.1,2.4)) +f*(.32*G(-6.5,3.6)-.34*G(-.4+.2*x,1.4)+.32*G(4.3,3.3))
  p[:,1]-=.33*back*G(.7,2.3)
 else:
  f=np.clip((z-.3)/7.5,0,1);f[1176:1388]=0
  patella=np.exp(-((x-.27)/4.5)**4)
  p[:,2]+=f*(patella*(.96*G(-.5,3.1)-.45*G(3.4,.99))-.52*G(-5.5,2.1)+.27*G(6.5,2.5))
  p+=((.078*G(-2+.17*x,2.6)-.075*G(3,2.3))*x*f)[:,None]*lat
  # Oblique creases away from the sewn tape.
  p[:,2]+=f*(1-patella)*(.46*G(-6+.43*x,1.25)-.36*G(-4+.43*x,1.3)+.38*G(5-.38*x,1.5))
""" + s[b:]
s=s.replace('lo=max(min(float(rec[u]),float(rec[u+6])) for u in [j0,j0+1])','lo=min(float(rec[j0+1]),float(rec[j0+7]))').replace('lo+.012','lo+(.055 if lo<.5 else .013)').replace('hi-(.026 if r["id"]=="86" else .004)','hi-(.072 if hi>1.67 else .012)').replace('-.04,np.minimum(.04','-.079,np.minimum(.079').replace('range(130)','range(192)').replace('step<120','step<172')
s=s.replace(" t=tri"," if not arm:p[:]=orig[part(k)]+.52*(p-orig[part(k)])\n t=tri").replace(".055 if lo<.5 else .013",".024 if lo<.5 else .009").replace(".072 if hi>1.67 else .012",".025 if hi>1.67 else .009").replace("for tt in set([","for tt in set([*([int(x) for x in np.argsort(sl[:,mi].min(1))[:4]] if not arm else []),*([int(x) for x in np.argsort(-sl[:,np.array(mi)+1].max(1))[:4]] if not arm else []),").replace("-.079,np.minimum(.079","-.036,np.minimum(.036").replace("-.61*G","-.46*G")
exec(s+"\nnp.save('sculpt18.npy',v);json.dump(W,open('weights18.json','w'))")
