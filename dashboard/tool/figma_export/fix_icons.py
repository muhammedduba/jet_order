# Icon instances whose names the generator did not map (icon/order...).
import json,glob,os
SC='./assets/screens/'
have={f[:-4] for f in os.listdir(SC+'../icons')}
alias={'2_arrow':'two_arrows','closee':'close','dolllar':'dollar'}
def fix(n):
    if (n.get('c')=='icon' or n.get('n','').startswith('icon/')) and not n.get('icon'):
        nm=alias.get(n['n'].split('/')[-1].strip().lower().replace(' ','_').replace('-','_'),None) or n['n'].split('/')[-1].strip().lower().replace(' ','_').replace('-','_')
        if nm in have: n['icon']=nm
    for c in n.get('ch',[]): fix(c)
for f in glob.glob(SC+'*.json'):
    d=json.load(open(f))
    for n in d['nodes']: fix(n)
    json.dump(d,open(f,'w'),ensure_ascii=False,separators=(',',':'))
# Dashboard: the Status column of the last transaction table was cut.
d=json.load(open(SC+'dashboard.json'))
cols=[]
def find(n):
    if n.get('c')=='Table Components' and n['p'].get('Type')=='Header' and n.get('tx',[''])[0]=='Status' and n['y']>1600: cols.append(n)
    for c in n.get('ch',[]): find(c)
for n in d['nodes']: find(n)
def parent_of(target,n):
    for c in n.get('ch',[]):
        if c is target: return n
        r=parent_of(target,c)
        if r: return r
for h in cols:
    p=None
    for n in d['nodes']:
        p=p or parent_of(h,n)
    if p and len([c for c in p['ch'] if c.get('c')=='Table Components'])==1:
        for i,st in enumerate(['Completed','Pending','Completed','Failed']):
            p['ch'].append({'k':'Inst','n':'Table Components','x':h['x'],'y':h['y']+52+60*i,'w':h['w'],'h':56,'tx':[st],'c':'Table Components','p':{'Style':'State','Type':'Row'},**({'bg':'FFF9F9F9'} if i%2 else {})})
json.dump(d,open(SC+'dashboard.json','w'),ensure_ascii=False,separators=(',',':'))
print('icons fixed, status cells',len(cols))

# Shared header-bar instances lost their title text: use the screen title.
for f in glob.glob(SC+'*.json'):
    d=json.load(open(f)); ch=False
    for n in d['nodes']:
        if n.get('n')=='header-bar' and not n.get('tx'):
            n['c']='header-bar'; n['tx']=[d['title'].split('/')[0].strip()]; ch=True
    if ch: json.dump(d,open(f,'w'),ensure_ascii=False,separators=(',',':'))
print('titles fixed')

# A near-black layer laid over a map photo is a blend layer in Figma; keep
# it as a faint tint so the map stays visible.
for f in glob.glob(SC+'*.json'):
    d=json.load(open(f)); ch=[False]
    def tint(n):
        kids=n.get('ch',[])
        imgs=[c for c in kids if c.get('img')]
        for c in kids:
            if imgs and c.get('bg','').upper() in ('FF050505','FF000000') and any(abs(c['w']-i['w'])<2 and abs(c['h']-i['h'])<2 for i in imgs):
                c['op']=0.06; ch[0]=True
            tint(c)
    for n in d['nodes']: tint(n)
    if ch[0]: json.dump(d,open(f,'w'),ensure_ascii=False,separators=(',',':')); print('tinted',f.split('/')[-1])
