"""Conservative cross-path spatial IDs; bounded compiler and actual persistent task sources."""
import copy,itertools,math
from fractions import Fraction
from test_backend import compiled_fixture,world,tick,run
from test_physical import clone_world

def pair():
 v=compiled_fixture();v.find(1,1,1,[3]);p=v.score['#pf_id','rw.sys']
 assert v.fn('api/path/compile_geometry',{'path':p})[1]
 while 'active_job' in v.data['railway:geometry']:v.fn('internal/geometry/worker')
 return v,1,p

def finish_map(v,limit=1200):
 for ticks in range(limit):
  if 'active_job' not in v.data['railway:conflicts']:return ticks
  before=v.data['railway:conflicts']['job']['processed'];v.fn('internal/conflicts/worker')
  if 'job' in v.data['railway:conflicts']:assert 0<=v.data['railway:conflicts']['job']['processed']-before<=16
 raise AssertionError('unbounded conflict job')

def compile_map(v,a,b,tile=12):
 assert v.fn('api/conflict/compile',dict(first=a,second=b,tile=tile))[1],v.data['railway:api']
 return v.data['railway:api']['result']['map']

def cell_box(lo,hi,tile):
 return set(itertools.product(*(range(math.floor(x/tile),math.floor(y/tile)+1) for x,y in zip(lo,hi))))

def oracle(v,path,tile):
 p=v.data['railway:graph']['paths']['p'+str(path)];g=v.data['railway:edge_geometry']['graphs']['g'+str(p['graph'])];result=set();edges={}
 for edge in p['edges']:
  cells=set()
  for seg in g['edges']['e'+str(edge)]['segments']:
   start=[seg['a'+a] for a in 'xyz'];end=[start[i]+math.floor(Fraction(seg['length']*seg['u'+a],1000)) for i,a in enumerate('xyz')]
   cells |= cell_box([min(a,b)-8000 for a,b in zip(start,end)],[max(a,b)+8000 for a,b in zip(start,end)],tile*10000)
  edges[edge]=cells;result |=cells
 return result,edges

def cells_for(m,ids):return {(m['resources']['r'+str(i)]['x'],m['resources']['r'+str(i)]['y'],m['resources']['r'+str(i)]['z']) for i in ids}

def main():
 base,a,b=pair();v=copy.deepcopy(base);mid=compile_map(v,a,b)
 # Reload after real progress, dropping every transient compiler score.
 v.fn('internal/conflicts/worker');progress=v.data['railway:conflicts']['job']['processed'];assert progress>0
 v.cmd('reload');v.score={k:x for k,x in v.score.items() if not k[0].startswith('#cm_')};finish_map(v)
 m=v.data['railway:conflicts']['maps']['m'+str(mid)];assert m['state']=='ready' and m['resource_count']==40,m
 assert m['resource_ids']==list(range(1,41)) and len(m['cells'])==40
 for p in (a,b):
  expected,edges=oracle(v,p,12);mapped=m['paths']['p'+str(p)];assert cells_for(m,mapped['resource_ids'])==expected
  for e in mapped['edges']:assert cells_for(m,e['resource_ids'])==edges[e['edge']]
  # Independently cover every actual movement kernel plus the native cart body.
  for frame in v.data['railway:geometry']['paths']['p'+str(p)]['frames']:
   start=[frame['a'+axis] for axis in 'xyz'];end=[start[i]+frame['d'+axis] for i,axis in enumerate('xyz')]
   lo=[min(x,y)-pad for x,y,pad in zip(start,end,(4900,0,4900))];hi=[max(x,y)+pad for x,y,pad in zip(start,end,(4900,7000,4900))]
   assert cell_box(lo,hi,120000)<=expected,(p,frame)
 first=set(m['paths']['p'+str(a)]['resource_ids']);second=set(m['paths']['p'+str(b)]['resource_ids'])
 assert (len(first&second),len(first-second),len(second-first))==(30,8,2)
 snap=copy.deepcopy(m);counter=v.data['railway:conflicts']['next_id'];assert compile_map(v,b,a)==mid
 assert v.data['railway:api']['result']['cached']==1 and m==snap and v.data['railway:conflicts']['next_id']==counter
 print('PASS exact independent swept-cell oracle, 3,410 actual movement kernels/cart envelopes, shared/private IDs, bounded 16-step quota and reload without transient scores.',flush=True)
 # Import all resource definitions atomically and reject mixing with the old motion layout.
 assert v.fn('api/authority/create')[1];n=v.data['railway:api']['result']['network']
 assert v.fn('api/authority/import_conflicts',{'network':n,'map':mid})[1]
 net=v.data['railway:authority']['networks']['n'+str(n)];saved=copy.deepcopy(net)
 assert net['resource_ids']==m['resource_ids'] and all(x['physical_map']==mid and x['owner']==0 for x in net['resources'].values())
 assert not v.fn('api/authority/import_conflicts',{'network':n,'map':mid})[1] and net==saved
 assert not v.fn('api/authority/compile_loop',dict(network=n,path=a,resources=list(range(1,9)),first_plan=1,count=20,speed=7.5,decel=2.5))[1] and net==saved
 assert v.fn('api/authority/create')[1];n2=v.data['railway:api']['result']['network'];saved=copy.deepcopy(v.data['railway:authority']['networks']['n'+str(n2)])
 v.programs['internal/conflicts/import_cell']=[]
 assert not v.fn('api/authority/import_conflicts',{'network':n2,'map':mid})[1] and v.data['railway:authority']['networks']['n'+str(n2)]==saved
 print('PASS atomic import, unchanged existing definitions, legacy movement-layout guard and rejected import-helper failure.',flush=True)
 # Cancellation, profile/source invalidation, resource limits and missing helper entry.
 for damage in ('cancel','profile','source_profile','discontinuity','noninteger','too_many_cells','helper'):
  w=copy.deepcopy(base)
  if damage=='discontinuity':w.data['railway:edge_geometry']['graphs']['g1']['edges']['e4']['segments'][0]['ax']+=100000
  if damage=='noninteger':w.data['railway:edge_geometry']['graphs']['g1']['edges']['e1']['segments'][0]['ux']=999.5
  tile=8 if damage=='too_many_cells' else 12;mi=compile_map(w,a,b,tile)
  if damage=='profile':w.score['#base_profile','rw.sys']=2
  if damage=='source_profile':w.data['railway:edge_geometry']['graphs']['g1']['profile']=2
  if damage=='helper':w.programs['internal/conflicts/cell']=[]
  if damage=='cancel':w.fn('internal/conflicts/worker');assert w.fn('api/conflict/cancel',{'map':mi})[1]
  finish_map(w);bad=w.data['railway:conflicts']['maps']['m'+str(mi)]
  assert bad['state']==('cancelled' if damage=='cancel' else 'failed'),(damage,bad)
  assert not w.data['railway:conflicts']['cache'] and 'cells' not in bad and 'paths' not in bad,damage
 print('PASS cancellation, source/profile changes, discontinuity, noninteger vectors, 64-cell limit and rejected worker: no ready partial map/cache.',flush=True)
 # Two independently directed edges trace the same physical line in reverse.
 w=copy.deepcopy(base);assert w.fn('api/graph/create')[1];g=w.score['#g_id','rw.sys']
 for node in (1,2):assert w.fn('api/graph/add_node',dict(graph=g,node=node))[1]
 for fr,to in ((1,2),(2,1)):assert w.fn('api/graph/add_edge',dict(graph=g,**{'from':fr,'to':to},cost=20000))[1]
 assert w.fn('api/graph/seal',{'graph':g})[1]
 w.data['railway:edge_geometry']['graphs']['g'+str(g)]={'profile':1,'edges':{
  'e1':{'from':1,'to':2,'length':200000,'segments':[dict(ax=0,ay=625,az=0,ux=1000,uy=0,uz=0,length=200000,yaw=-90.)]},
  'e2':{'from':2,'to':1,'length':200000,'segments':[dict(ax=200000,ay=625,az=0,ux=-1000,uy=0,uz=0,length=200000,yaw=90.)]}}}
 paths=[]
 for start,via in ((1,2),(2,1)):
  w.find(g,start,start,[via]);p=w.score['#pf_id','rw.sys'];paths.append(p)
  assert w.fn('api/path/compile_geometry',{'path':p})[1]
  while 'active_job' in w.data['railway:geometry']:w.fn('internal/geometry/worker')
 mi=compile_map(w,*paths);finish_map(w);same=w.data['railway:conflicts']['maps']['m'+str(mi)];assert same['state']=='ready',same
 assert set(same['paths']['p'+str(paths[0])]['resource_ids'])==set(same['paths']['p'+str(paths[1])]['resource_ids'])
 for bad in (0,-1,1.5):assert not w.fn('api/conflict/status',{'map':bad})[1]
 print('PASS opposite directed edge identities alias the same physical cells; invalid map IDs reject.',flush=True)
 # Real task adapter, including ownership assertions, cargo and repeat cached mode.
 v,m,p,c=world(base,20,suite='conflicts');saved={39:clone_world(v)}
 for elapsed in range(3000):
  tick(v,m);r=v.data['railway:tasks']['tasks']['t1']['report']
  if r['stage'] not in saved and 'active' in v.data['railway:tasks']:saved[r['stage']]=clone_world(v)
  if 'active' not in v.data['railway:tasks']:break
 assert r['state']=='passed' and r['checks_passed']==12 and r['suite']==22 and r['reloads_verified']==1 and r['reload_mode']=='compiling',r
 assert c[-1]['Items'][0]['count']==13 and m['_scores']['rw.auth']==0 and not v.data['railway:authority'].get('networks',{})
 map_id=r['map'];ready=copy.deepcopy(v.data['railway:conflicts']['maps']['m'+str(map_id)]);entities=copy.deepcopy([e['UUID'] for e in v.entities])
 v.switch(p);assert v.fn('api/test/conflicts',{'train':1})[1];task=v.data['railway:api']['result']['task'];run(v,m,limit=100)
 r=v.data['railway:tasks']['tasks']['t'+str(task)]['report'];assert r['state']=='passed' and r['checks_passed']==12 and r['reload_mode']=='ready_cache',r
 assert v.data['railway:conflicts']['maps']['m'+str(map_id)]==ready and [e['UUID'] for e in v.entities]==entities
 print('PASS all 12 actual scenario assertions, compiling reload, repeated cached reload, logical spatial exclusion/independence and cargo-preserving held restoration.',flush=True)
 for stage in range(39,46):
  w,wm,wp,wc=clone_world(saved[stage][0]);w.switch(wp);assert w.fn('api/task/cancel',{'task':1})[1];run(w,wm,limit=10)
  rr=w.data['railway:tasks']['tasks']['t1']['report'];assert rr['state']=='cancelled' and 'active_job' not in w.data['railway:conflicts'],(stage,rr)
  assert wc[-1]['Items'][0]['count']==13 and wm['_scores']['rw.route']==1 and wm['_scores']['rw.run']==0
 print('PASS cancellation at all seven conflict stages; no map job/test ownership leak and no cart/terrain creation.',flush=True)
 for count in (1,64):
  w,wm,wp,wc=world(base,count,suite='conflicts',origin=[-123.0,65.0625,477.375]);run(w,wm,limit=3000);rr=w.data['railway:tasks']['tasks']['t1']['report']
  assert rr['state']=='passed' and rr['checks_passed']==12 and wc[-1]['Items'][0]['count']==13,rr
 print('PASS independent 1/64-cart held scenarios at negative/fractional world origins.',flush=True)

if __name__=='__main__':main()
