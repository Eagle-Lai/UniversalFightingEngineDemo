from pathlib import Path
s=Path('final20.py').read_text(encoding='utf-8-sig').split('# 86, frame')[0].replace('Final19','Trial2').replace('Before/Trial2','Trial2').replace('Before/weights','weights').replace('Before/sculpt','sculpt')
s=s[:s.index(' if arm:')]+" if arm:continue\n"+s[s.index(' t=tri'):]
s=s.replace("lo=max(min(float(rec[u]),float(rec[u+6])) for u in [j0,j0+1])","lo=min(float(rec[j0+1]),float(rec[j0+7]))").replace("lo+.012","lo+(.019 if lo<.4 else .004)").replace('hi-(.026 if r["id"]=="86" else .004)','hi-(.016 if hi>1.73 else .003)').replace('for tt in set([','for tt in set([*np.argsort(sl[:,mi].min(1))[:6],*np.argsort(-sl[:,np.array(mi)+1].max(1))[:6],').replace('+.075','+.021').replace('-.075','-.021').replace('range(130)','range(220)').replace('step<120','step<210')
exec(s+"\nnp.save('sculpt18.npy',v);json.dump(W,open('weights18.json','w'))")
