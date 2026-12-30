from pathlib import Path
import sys,json
T=Path(sys.argv[1])
d=json.loads((T/'boards.json').read_bytes())
for n in range(6,12):
 folder={6:'A',7:'B',8:'A',9:'C',10:'B',11:'C'}[n]
 v=['<!doctype html><meta charset=utf-8><style>body{margin:0;background:#192330;color:#fff;font:15px Microsoft YaHei}main{display:grid;grid-template-columns:1fr 1fr;gap:8px;margin:12px}p{margin:0;width:664px;background:#263549;text-align:center}img{width:322px;height:215px;object-fit:contain;vertical-align:middle}</style><main>']
 for b in d:
  key,f=b['key'],b['f']
  if int(key[:2])!=n:continue
  group='pair5' if key.endswith(('_51','_C51')) else 'test'+folder
  if key in ['07_TingYu_68','10_ChiLun_35','09_MoChao_87','11_ShuangPai_68']:group='retime'
  path=T/f'{group}/{key}_0_{f:03d}.jpg'
  assert path.exists(),path
  v.append(f'<p><a href="index.html#{key}~{f}"><img src="frames/{key}_{f}.png"><img src="{group}/{path.name}"></a><br>{key}　F{f}　 ·　{b["goal"]}</p>')
 (T/f'wall{n}.html').write_text(''.join(v)+'</main>',encoding='utf8')
