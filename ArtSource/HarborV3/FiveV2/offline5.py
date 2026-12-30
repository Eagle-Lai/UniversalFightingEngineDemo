from parts import *
import base64
imgs={str(i):'data:image/png;base64,'+base64.b64encode((W/'Web04'/(n+'.png')).read_bytes()).decode() for i,n in roles.items()}
html=(W/'Review05.html').read_text('utf8').replace("img.src='Web04/'+roles[i]+'.png'",'img.src=localDye[i]').replace('function put(i,n,v,t){','const localDye='+json.dumps(imgs)+'\nfunction put(i,n,v,t){')
assert html.count('data:image/png;base64,')==5
with (W/'HarborFive.html').open('x',encoding='utf8') as f:f.write(html)
