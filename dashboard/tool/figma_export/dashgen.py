import re, json, os, shutil, sys
SRC=['/root/collect/out/dash.txt','/root/collect/out/dashB.txt']
OUT='.'
screens={}; order=[]
for src in SRC:
    cur=None
    for line in open(src, encoding='utf-8'):
        line=line.rstrip('\n')
        m=re.match(r'######## SCREEN (\S+) (.*) (\d+)x(\d+)$',line)
        if m:
            cur=(m.group(1),m.group(2).strip(),int(m.group(3)),int(m.group(4)),[])
            if m.group(1) not in [o[0] for o in order]: order.append((m.group(1),cur[1]))
            key=m.group(1)
            if key not in screens or len(screens[key][4])==0: screens[key]=cur
            else: screens.setdefault('_alt_'+key+str(len(screens)),cur)
            continue
        if cur is not None and line.strip(): cur[4].append(line)
# pick longest body per id
best={}
for k,v in screens.items():
    sid=v[0]
    if sid not in best or len(v[4])>len(best[sid][4]): best[sid]=v

ICON_ALIAS={'closee':'close','2_arrow':'two_arrows','eys':'eye','usa_flag':'usa_flag','mines':'minus','dolllar':'dollar','arrowback_icon':'arrow_back','checkbox_ture':'checkbox_true','radio_ture':'radio_true','list':'list_dark','grid_iocn':'grid_dark','profile_stroke_icon':'profile_stroke','arrow_lineright2':'arrow_line_right2','arrow_line_left2':'arrow_line_left2'}
ICONS=set(f[:-4] for f in os.listdir(OUT+'/assets/icons'))
def icon_name(n):
    n=n.replace('icon/','').strip()
    n=re.sub(r'([a-z0-9])([A-Z])',r'\1_\2',n).lower().replace('-','_').replace(' ','_')
    n=re.sub('_+','_',n)
    n=ICON_ALIAS.get(n,n)
    if n not in ICONS:
        for cand in [n.replace('_icon',''), n.rstrip('s')]:
            if cand in ICONS: return cand
        return None
    return n

def parse_style(s):
    # Black 32 lh120% L
    parts=s.split()
    st={'w':parts[0] if parts else 'Regular'}
    for p in parts[1:]:
        if re.match(r'^\d+(\.\d+)?$',p): st['s']=float(p)
        elif p.startswith('lh') and p.endswith('%'): st['lh']=float(p[2:-1])/100
        elif p in ('L','C','R','J'): st['a']=p
    return st

def color(c):
    m=re.match(r'#([0-9a-fA-F]{6})(?:@([\d.]+))?',c)
    if not m: return None
    a=float(m.group(2)) if m.group(2) else 1.0
    return '%02X%s'%(round(a*255),m.group(1).upper())

IMG_DIR='/root/collect/dimg'; IMGS=set(f[:10] for f in os.listdir(IMG_DIR))
used_imgs=set()
def parse_line(line):
    m=re.match(r'^(\d+) (\S+) "((?:[^"\\]|\\.)*)" (-?[\d.]+),(-?[\d.]+) ([\d.]+)x([\d.]+)(.*)$',line)
    if not m:
        m2=re.match(r'^(\d+) ~SAME (-?[\d.]+),(-?[\d.]+) ([\d.]+)x([\d.]+)(?: T:(.*))?$',line)
        if m2:
            return {'same':True,'d':int(m2.group(1)),'x':float(m2.group(2)),'y':float(m2.group(3)),'w':float(m2.group(4)),'h':float(m2.group(5)),'texts':[t.strip() for t in (m2.group(6) or '').split(' | ')] if m2.group(6) else []}
        return None
    d,typ,name,x,y,w,h,rest=m.groups()
    n={'d':int(d),'k':typ,'n':name,'x':float(x),'y':float(y),'w':float(w),'h':float(h)}
    if '[BLOCKED' in rest: rest=rest.split('[BLOCKED')[0]
    tm=re.search(r'T\[([^\]]*)\] "(.*)"(?: SEG:.*)?$',rest)
    if tm:
        n['st']=parse_style(tm.group(1)); n['text']=tm.group(2).replace('\\n','\n')
        rest=rest[:tm.start()]
    xm=re.search(r'TX\{(.*)\}\s*$',rest)
    if xm:
        n['tx']=[t for t in xm.group(1).split('|')]
        rest=rest[:xm.start()]
    cm=re.search(r'<([^>]*)>',rest)
    if cm:
        comp=cm.group(1); parts=comp.split('/',1)
        n['c']=parts[0]
        if len(parts)>1:
            props={}
            for kv in parts[1].split(','):
                if '=' in kv:
                    a,b=kv.split('=',1); props[a.strip()]=b.strip()
            n['p']=props
        rest=rest[:cm.start()]+rest[cm.end():]
    bm=re.search(r'bg=(\S+)',rest)
    if bm:
        b=bm.group(1)
        if b.startswith('IMG:'):
            h10=b[4:14]
            if h10 in IMGS: n['img']=h10; used_imgs.add(h10)
            mm=re.search(r'\|(#[0-9a-fA-F]{6}(?:@[\d.]+)?)',b)
            if mm: n['ov']=color(mm.group(1))
        elif b.startswith('#'): n['bg']=color(b)
        elif b.startswith('g'): n['grad']=b
    dm=re.search(r'bd=(#[0-9a-fA-F]{6}(?:@[\d.]+)?)/([\d.]+|mix)(dash)?',rest)
    if dm:
        n['bd']=color(dm.group(1)); n['bw']=1.0 if dm.group(2)=='mix' else float(dm.group(2))
        if dm.group(3): n['dash']=1
        if dm.group(2)=='mix': n['bmix']=1
    rm=re.search(r' r=([\d./]+)',rest)
    if rm:
        v=rm.group(1)
        n['r']=[float(a) for a in v.split('/')] if '/' in v else float(v)
    om=re.search(r' op([\d.]+)',rest)
    if om: n['op']=float(om.group(1))
    if 'fx=Dsh' in rest:
        fm=re.search(r'fx=Dsh\((-?[\d.]+),(-?[\d.]+),r([\d.]+),(#[0-9a-fA-F]{6}(?:@[\d.]+)?)\)',rest)
        if fm: n['sh']=[float(fm.group(1)),float(fm.group(2)),float(fm.group(3)),color(fm.group(4))]
    if 'VECGROUP' in rest: n['vec']=1
    if '[SAME]' in rest: n['same_ref']=1
    if 'rot180' in rest: n['rot']=180
    return n

import copy
def build(lines):
    root={'d':-1,'ch':[]}; stack=[root]
    for line in lines:
        n=parse_line(line)
        if n is None: continue
        d=n['d']
        while stack and stack[-1]['d']>=d: stack.pop()
        parent=stack[-1]
        if n.get('same'):
            prev=None
            for c in reversed(parent.get('ch',[])):
                if c['d']==d: prev=c; break
            if prev is None: continue
            clone=copy.deepcopy(prev); dx=n['x']-prev['x']; dy=n['y']-prev['y']
            texts=list(n['texts'])
            def shift(node):
                node['x']+=dx; node['y']+=dy
                for c in node.get('ch',[]): shift(c)
            shift(clone)
            def retext(node):
                if not texts: return
                if 'text' in node: node['text']=texts.pop(0)
                elif 'tx' in node:
                    node['tx']=[(texts.pop(0) if (texts and not t.startswith('@')) else t) for t in node['tx']]
                for c in node.get('ch',[]): retext(c)
            retext(clone)
            parent.setdefault('ch',[]).append(clone)
            continue
        n['ch']=[]
        parent['ch'].append(n); stack.append(n)
    return root['ch']

def clean(node):
    out={}
    for k,v in node.items():
        if k in ('d','ch','same_ref'): continue
        if isinstance(v,float) and v==int(v): v=int(v)
        out[k]=v
    if 'tx' in out:
        out['tx']=[(('@'+icon_name(t[1:])) if (t.startswith('@') and icon_name(t[1:])) else (None if t.startswith('@') else t)) for t in out['tx']]
        out['tx']=[t for t in out['tx'] if t is not None]
    if node['k']=='Inst' and ('c' in node) and (node['c'].startswith('icon/') or node['c'].endswith('_icon')):
        nm=icon_name(node['c'])
        if nm: out['icon']=nm
    ch=[clean(c) for c in node.get('ch',[])]
    if ch: out['ch']=ch
    return out

def slug(name):
    s=re.sub(r'[^a-z0-9]+','_',name.lower()).strip('_')
    return s or 'screen'

manifest=[]; slugs={}
os.makedirs(OUT+'/assets/screens',exist_ok=True)
for f in os.listdir(OUT+'/assets/screens'): os.remove(OUT+'/assets/screens/'+f)
for sid,name in order:
    if sid not in best: continue
    _,nm,w,h,lines=best[sid]
    nodes=build(lines)
    if not nodes: continue
    top=nodes[0]
    kids=top.get('ch',[])
    is_page=any(k.get('n')=='Sidebar' for k in kids)
    title=None
    for k in kids:
        if k.get('c')=='header-bar' and k.get('tx'): title=k['tx'][0]; break
    if not is_page:
        def first_text(n):
            if 'text' in n and n['st'].get('s',0)>=20: return n['text'].strip()
            for c in n.get('ch',[]):
                r=first_text(c)
                if r: return r
            return None
        title=first_text(top)
    content=[c for c in kids if c.get('n') not in ('Sidebar','Header')]
    if is_page:
        bbox=[208,72,1280,h]
    else:
        xs=[c['x'] for c in content]; ys=[c['y'] for c in content]
        xe=[c['x']+c['w'] for c in content]; ye=[c['y']+c['h'] for c in content]
        bbox=[min(xs),min(ys),max(xe),max(ye)] if content else [0,0,w,h]
    s=slug(nm)
    if s in slugs: slugs[s]+=1; s='%s_%d'%(s,slugs[s])
    else: slugs[s]=1
    data={'id':sid,'name':nm.strip(),'slug':s,'title':(title or nm).strip(),'page':is_page,'w':w,'h':h,'bbox':bbox,'bg':color(top['bg']) if 'bg' in top else None,'nodes':[clean(c) for c in content]}
    json.dump(data,open(OUT+'/assets/screens/%s.json'%s,'w'),ensure_ascii=False,separators=(',',':'))
    manifest.append({k:data[k] for k in ('id','name','slug','title','page','w','h','bbox')}|{'nodes':len(lines)})
json.dump(manifest,open('/root/gen/manifest.json','w'),ensure_ascii=False,indent=0)
os.makedirs(OUT+'/assets/images',exist_ok=True)
for h10 in used_imgs:
    shutil.copy(f'{IMG_DIR}/{h10}.jpg', f'{OUT}/assets/images/{h10}.jpg')
print(len(manifest),'screens', sum(1 for m in manifest if m['page']),'pages', len(used_imgs),'images')
for m in manifest: print(m['slug'], m['page'], m['title'][:30], m['nodes'])
