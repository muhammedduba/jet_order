# The Orders list frame lost its screen header in the export, so its body
# was appended to the Dashboard. Move it out into orders.json.
import json
SC='./assets/screens/'
d=json.load(open(SC+'dashboard.json'))
i=next(k for k,n in enumerate(d['nodes']) if n.get('n')=='Frame 26932')
body=d['nodes'][i:]; d['nodes']=d['nodes'][:i]
def bottom(ns): return max(n['y']+n['h'] for n in ns)
d['bbox'][3]=bottom(d['nodes'])+24
o=dict(d); o.update(id='2:orders', name='Orders', slug='orders', title='Orders', nodes=body)
for n in body:
    if n.get('n')=='header-bar': n['c']='header-bar'; n['tx']=['Orders']
o['bbox']=[208,72,1280,bottom(body)+40]
json.dump(d,open(SC+'dashboard.json','w'),ensure_ascii=False,separators=(',',':'))
json.dump(o,open(SC+'orders.json','w'),ensure_ascii=False,separators=(',',':'))
print('dashboard',d['bbox'],'orders',o['bbox'])
