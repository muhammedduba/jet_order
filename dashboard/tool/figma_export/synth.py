# Builds the list pages that were missing from the Figma dumps by reusing a
# real list page's layout with new columns and rows.
import json, copy, random
SC='./assets/screens/'
random.seed(7)
def load(s): return json.load(open(SC+s+'.json'))
def walk(n,f):
    f(n)
    for c in n.get('ch',[]): walk(c,f)

def synth(base, slug, title, cols, rows, add=None, search=None, drop=None):
    d=copy.deepcopy(load(base)); d['slug']=slug; d['title']=title; d['name']=title; d['id']='synth:'+slug
    heads=[]; cells=[]
    def f(n):
        if n.get('c')=='header-bar': n['tx']=[title]
        if n.get('c')=='Table Components':
            (heads if n['p'].get('Type')=='Header' else cells).append(n)
        if n.get('c')=='Input' and n['p'].get('Type')=='Search' and search: n['tx']=['@search_stroke',search]
        if n.get('c')=='Button' and add and any(t.lower().startswith('add') for t in n.get('tx',[])):
            n['tx']=['@plus',add]
    for n in d['nodes']: walk(n,f)
    drops=[]
    for n in d['nodes']: walk(n, lambda m: drops.append(m) if m.get('c')=='Dropdown' else None)
    if drop:
        for m,(lab,opts) in zip(drops,drop):
            m['tx']=[lab,'Select',lab]+sum([[o,'@close'] for o in opts],[])+['@arrow_down']
            m['p']['Type']='Multiselect' if opts else 'One select'
    heads.sort(key=lambda n:n['x'])
    assert len(heads)==len(cols),(base,len(heads))
    for h,(name,style) in zip(heads,cols): h['tx']=[name,'@two_arrows']
    for ci,(h,(name,style)) in enumerate(zip(heads,cols)):
        col=sorted([c for c in cells if c['x']==h['x']],key=lambda c:c['y'])
        for ri,c in enumerate(col):
            c['p']['Style']=style
            r=rows[ri%len(rows)]
            c['tx']=['@more','@edit'] if style=='Ations' else ([r[ci]] if style!='toggle' else ['@toggle_on' if ri%3 else '@toggle_off','Active'])
    json.dump(d,open(SC+slug+'.json','w'),ensure_ascii=False,separators=(',',':'))
    return slug

names=['Eleanor Pena','Brooklyn Simmons','Cody Fisher','Jenny Wilson','Kristin Watson','Darlene Robertson','Ralph Edwards','Albert Flores','Savannah Nguyen','Jacob Jones']
stores=['Sweet Spot','Academiao','Store 2','Meiji Co.','Sweet','Delta','Whirlpool','Coach','Zain','Orange']
states=['New','Pending','Processing','Completed','Delivered','Rejected','Refunded','Pending','Completed','New']
dates=[f'{d} Aug 22 - {h}:14 pm' for d,h in zip(range(10,20),[12,13,14,15,16,17,18,19,20,21])]
orders=[[f'#1472{i}',names[i],stores[i],dates[i],states[i],''] for i in range(10)]
taxes=[[n,r,'Jordan',a,s,''] for n,r,a,s in [('Sales tax','16%','All products','Active'),('Service fee','5%','Services','Active'),('Luxury tax','25%','Electronics','Inactive'),('Food tax','4%','Food','Active'),('Import duty','10%','Imported','Pending')]]
synth('tags','taxes','Taxes',[('Tax name','txt'),('Rate','txt'),('Country','txt'),('Applied on','txt'),('Status','State'),('Actions','Ations')],taxes,add='Add new tax',search='Search tax name',
      drop=[('Country',['Jordan']),('Status',[])])
areas=[[a,c,'Jordan',p,s,''] for a,c,p,s in [('Zahran street','Amman','1.2 JOD','Active'),('Rabyh','Amman','1.2 JOD','Active'),('Khalda','Amman','1.5 JOD','Active'),('Sweifieh','Amman','1.0 JOD','Inactive'),('Downtown','Irbid','2.0 JOD','Active'),('Aqaba port','Aqaba','3.5 JOD','Pending')]]
synth('tags','delivery_areas','Delivery Areas',[('Area','txt'),('City','txt'),('Country','txt'),('Delivery price','txt'),('Status','State'),('Actions','Ations')],areas,add='Add new delivery areas',search='Search area name',
      drop=[('City',['Amman']),('Status',[])])
tpl=[[s,a,n,r,''] for s,a,n,r in [('New','Auto','Email, SMS','Admin'),('Preparing','Manual','Mobile','Shop'),('Delivery','Auto','SMS','Driver'),('Delivered','Auto','Email','Admin'),('Partially Delivered','Manual','Email, SMS','Admin')]]
synth('my_clients','order_action_templates','Order Action Templates',[('State','txt'),('Complete','txt'),('Notifications','txt'),('Roles','txt'),('Actions','Ations')],tpl,search='Search by state')
print('ok')

# The store form body of "Edit store/Basic settings" was cut out of the
# export. Put back the fields the design system uses there.
import glob
def inp(label,x,y,w,val,h=82,t='Default'):
    return {'k':'Inst','n':'Input','x':x,'y':y,'w':w,'h':h,'tx':[label,val],'c':'Input','p':{'State':'with data','Type':t}}
def dd(label,x,y,w,val):
    return {'k':'Inst','n':'Dropdown','x':x,'y':y,'w':w,'h':82,'tx':[label,val,label,'@arrow_down'],'c':'Dropdown','p':{'Open':'Off','Style':'Outline','Type':'One select','Search':'Off','Selected':'On'}}
def btn(t,flag,x,y):
    return {'k':'Inst','n':'Button','x':x,'y':y,'w':141,'h':44,'tx':['@'+flag,t],'c':'Button','p':{'Type':'Ghost','Icon':'with_left','State':'Active','Size':'medium'},'bg':'00FBFBFB','r':8}
for f in glob.glob(SC+'edit_store_basic_settings*.json'):
    d=json.load(open(f)); hit=[]
    for n in d['nodes']: walk(n, lambda m: hit.append(m) if m.get('n')=='Frame 313' and m['h']>500 else None)
    for fr in hit:
        g=[c for c in fr.get('ch',[]) if c.get('n')=='Group 91']
        if not g or any(c.get('n')=='restored' for c in fr['ch']): continue
        x0,y0=fr['x'],fr['y']
        for c in g[0].get('ch',[]):
            if c.get('n')=='Group 63': c['ch']=[btn('Arabic*','jordan_flag',c['x'],c['y']),btn('English','english_flag',c['x']+162,c['y'])]
        fr['ch'].append({'k':'Fram','n':'restored','x':x0+48,'y':y0+204,'w':632,'h':330,'ch':[
            inp('Phone number',x0+48,y0+204,308,'+962 7 9000 1234'),inp('Email',x0+372,y0+204,308,'store@jetorder.com'),
            dd('Store type',x0+48,y0+302,308,'Restaurant'),dd('City',x0+372,y0+302,308,'Irbid'),
            inp('About store',x0+48,y0+400,632,'Fresh food from the heart of Irbid, delivered fast with JetOrder.',h=130,t='richbox')]})
    json.dump(d,open(f,'w'),ensure_ascii=False,separators=(',',':'))
print('patched store form')

# "Add new user" lost its form body in the export: rebuild it.
d=load('add_new_user'); fr=[]
for n in d['nodes']: walk(n, lambda m: fr.append(m) if m.get('n')=='Frame 59' else None)
f59=fr[0]
if not f59.get('ch'):
    x,y=f59['x'],f59['y']
    def i2(label,xx,yy,w,hint): return {'k':'Inst','n':'Input','x':xx,'y':yy,'w':w,'h':82,'tx':[label,hint],'c':'Input','p':{'State':'Default','Type':'Default'}}
    def d2(label,xx,yy,w,multi=False): return {'k':'Inst','n':'Dropdown','x':xx,'y':yy,'w':w,'h':82,'tx':[label,'Select',label,'@arrow_down'],'c':'Dropdown','p':{'Open':'Off','Style':'Outline','Type':'Multiselect' if multi else 'One select','Search':'Off','Selected':'Off'}}
    def cb(t,xx,yy,on): return {'k':'Inst','n':'Checkbox','x':xx,'y':yy,'w':240,'h':32,'tx':['@checkbox_true' if on else '@checkbox_false',t],'c':'Checkbox','p':{'State':'On' if on else 'Off','Active':'On','With info':'Off'}}
    f59['ch']=[i2('First name',x,y,356,'First name'),i2('Last name',x+372,y,356,'Last name'),
               i2('Email',x,y+98,356,'Email'),i2('Phone number',x+372,y+98,356,'Phone number'),
               d2('Role',x,y+196,356),d2('Stores',x+372,y+196,356,True),
               i2('Password note',x,y+294,728,'An invite link is sent to the email'),
               cb('Active user',x,y+400,True),cb('Can manage orders',x+250,y+400,True),cb('Can manage products',x+500,y+400,False)]
    d['nodes'][0]['ch'].append({'k':'Fram','n':'Frame 431','x':700,'y':718,'w':304,'h':44,'ch':[
        {'k':'Inst','n':'Button','x':700,'y':718,'w':140,'h':44,'tx':['Cancel'],'c':'Button','p':{'Type':'Secondary','Icon':'text_only','State':'Active','Size':'medium'},'bg':'FFE2E2E5','r':8},
        {'k':'Inst','n':'Button','x':864,'y':718,'w':140,'h':44,'tx':['Save'],'c':'Button','p':{'Type':'Primary','Icon':'text_only','State':'Active','Size':'medium'},'bg':'FFEF227F','r':8}]})
    json.dump(d,open(SC+'add_new_user.json','w'),ensure_ascii=False,separators=(',',':'))
# The vector art of the product grid is no chart.
d=load('products_grid')
walk({'ch':d['nodes'],'x':0,'y':0}, lambda m: m.pop('vec',None))
json.dump(d,open(SC+'products_grid.json','w'),ensure_ascii=False,separators=(',',':'))
print('user form rebuilt')
