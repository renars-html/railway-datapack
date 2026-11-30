"""Physical interval/cap/lifecycle checks over shipped sources, not Minecraft physics."""
import copy,random
from test_backend import compiled_fixture,world,run,report,tick
from world_vm import WorldVM

def clone_world(v):
 v.switch(None)
 w=WorldVM();w.data=copy.deepcopy(v.data);w.score=copy.deepcopy(v.score);w.entities=copy.deepcopy(v.entities);w.reloads=v.reloads
 m=next(e for e in w.entities if 'railway.active' in e.get('Tags',[]))
 p=next(e for e in w.entities if e['id']=='minecraft:player')
 carts=sorted((e for e in w.entities if 'railway.cart' in e.get('Tags',[])),key=lambda e:e['_scores']['rw.car'])
 w.switch(m);w.origin=m['Pos'].copy()
 return w,m,p,carts

def draft(v):
 assert v.fn('api/authority/create')[1];n=v.score['#au_id','rw.sys']
 for r in range(1,9):assert v.fn('api/authority/add_resource',{'network':n,'resource':r,'junction':0})[1]
 return n

def compile_args(n,**extra):
 d=dict(network=n,path=1,resources=list(range(1,9)),first_plan=1,count=20,speed=7.5,decel=2.5);d.update(extra);return d

def compiler_checks(base):
 v=WorldVM();v.data=copy.deepcopy(base.data);v.score=copy.deepcopy(base.score)
 for count in (1,3,20,64):
  for speed in (.05,7.5,20):
   for brake in (2,2.5,5):
    n=draft(v);assert v.fn('api/authority/compile_loop',compile_args(n,count=count,speed=speed,decel=brake))[1]
    net=v.data['railway:authority'].get('networks',{})['n'+str(n)];layout=net['layout'];length=layout['length'];velocity=layout['cruise_cap'];decel=layout['brake_min']
    stop=sum(range(velocity-decel,0,-decel))
    for i,interval in enumerate(layout['intervals']):
     assert interval['start']==i*length//8 and interval['end']==(i+1)*length//8
     held={r['resource'] for r in net['plans']['p'+str(interval['plan'])]['requirements']}
     for head in (interval['start'],(interval['start']+interval['end'])//2,interval['end']-1):
      rear=head-(count-1)*13000-layout['margin'];front=head+stop+velocity+layout['margin']
      needed={r['resource'] for r in layout['intervals'] if any(r['start']+shift*length<front and r['end']+shift*length>rear for shift in range(-2,3))}
      assert needed<=held,(count,speed,brake,head,needed,held)
    # Forward grants cover head + braking, but never reserve the old rear merely for spacing.
    for interval in layout['intervals']:
     held={r['resource'] for r in net['plans']['p'+str(interval['rolling_plan'])]['requirements']}
     for head in (interval['start'],interval['end']-1):
      front=head+stop+velocity+layout['margin']
      needed={r['resource'] for r in layout['intervals'] if any(r['start']+shift*length<front and r['end']+shift*length>head for shift in (0,1,2))}
      assert needed<=held,(count,speed,brake,head,needed,held)
     assert len(held)==min(8,layout['forward_blocks']+1)
    snap=copy.deepcopy(net);assert not v.fn('api/authority/compile_loop',compile_args(n))[1];assert net==snap
 print('PASS 36 compiled envelopes: every boundary/midpoint covers the full consist plus independently summed braking distance.',flush=True)
 for extra in ({'count':0},{'count':65},{'speed':20.1},{'decel':1.5},{'first_plan':18},{'resources':[1]*8},{'resources':list(range(1,8))},{'resources':[1,2,3,4,5,6,7,9]},{'resources':[1.5,2,3,4,5,6,7,8]},{'resources':[{'x':1},2,3,4,5,6,7,8]}):
  n=draft(v);snap=copy.deepcopy(v.data['railway:authority'].get('networks',{})['n'+str(n)])
  assert not v.fn('api/authority/compile_loop',compile_args(n,**extra))[1],extra
  assert v.data['railway:authority'].get('networks',{})['n'+str(n)]==snap
 n=draft(v);edges=v.data['railway:graph']['paths']['p1']['edges'];saved_edges=edges.copy();edges.append(edges[0])
 assert not v.fn('api/authority/compile_loop',compile_args(n))[1]
 v.data['railway:graph']['paths']['p1']['edges']=saved_edges
 assert not getattr(v,'parse_errors',[])
 print('PASS invalid layouts/caps/resources reject atomically without malformed macro paths.',flush=True)

def main():
 base=compiled_fixture();compiler_checks(base)
 # Capture a single real-source scenario and reuse its checkpoints for lifecycle faults.
 v,m,p,c=world(base,20,suite='physical');saved={17:clone_world(v)}
 for elapsed in range(8000):
  tick(v,m);stage=report(v)['stage']
  if stage not in saved and 'active' in v.data['railway:tasks']:saved[stage]=clone_world(v)
  if 'active' not in v.data['railway:tasks']:break
 else:raise AssertionError(report(v))
 assert report(v)['state']=='passed' and report(v)['checks_passed']==18 and report(v)['reloads_verified']==2,report(v)
 assert v.score['@s','rw.auth']==0 and not v.data['railway:authority'].get('networks',{})
 print('PASS complete 20-cart motion, exact protected-boundary stop, reload wait, auto-resume, real handover/tail release and restored held service.',flush=True)
 for stage in range(17,32):
  w,wm,wp,wc=clone_world(saved[stage][0]);w.switch(wp);assert w.fn('api/task/cancel',{'task':1})[1]
  tick(w,wm)
  assert report(w)['state']=='cancelled' and wm['_scores']['rw.auth']==0
  assert not w.data['railway:authority'].get('networks',{})
 print('PASS cancellation cleanup at all fifteen physical task stages.',flush=True)
 # Unavailable membership retains the real physical footprint until actual UUIDs return.
 w,wm,wp,wc=clone_world(saved[18][0]);n=wm['_scores']['rw.auth'];held=copy.deepcopy(w.data['railway:authority'].get('networks',{})['n'+str(n)]['resources'])
 w.entities.remove(wc[0]);tick(w,wm)
 assert report(w)['state']=='failed' and report(w)['physical_cleanup_pending']==1
 assert wm['_scores']['rw.auth']==n and wm['_scores']['rw.authhalt']==1
 assert held==w.data['railway:authority'].get('networks',{})['n'+str(n)]['resources']
 w.entities.append(wc[0]);w.data['railway:scratch']['ctx']['id']=999;w.switch(wp);assert w.fn('api/task/cleanup',{'task':1})[1],w.data['railway:api']
 assert not w.data['railway:authority'].get('networks',{}) and wm['_scores']['rw.auth']==0
 assert wc[-1]['Items'][0]['count']==13
 print('PASS missing-member retention, cargo preservation and explicit cleanup after the same UUID returns.',flush=True)
 # An unexpected marker-origin change must freeze carts at the recorded origin, not teleport them sideways.
 w,wm,wp,wc=clone_world(saved[18][0]);positions=copy.deepcopy([e['Pos'] for e in wc]);wm['Pos'][0]+=1
 tick(w,wm)
 assert report(w)['state']=='failed' and report(w)['physical_cleanup_pending']==1
 assert [e['Pos'] for e in wc]==positions
 wm['Pos'][0]-=1;w.switch(wp);assert w.fn('api/task/cleanup',{'task':1})[1]
 print('PASS changed-origin fault freezes at the recorded deployment and retains ownership until repair.',flush=True)
 # Production controls are exercised as authorized task actions; no concurrent operator edit races.
 w,wm,wp,wc=clone_world(saved[18][0]);w.switch(wp);w.score['#task_action','rw.sys']=1
 assert w.fn('api/train/suspend_authority',{'train':1})[1]
 held=copy.deepcopy(w.data['railway:authority'].get('networks',{}))
 assert not w.fn('api/train/start',{'train':1})[1]
 assert held==w.data['railway:authority'].get('networks',{})
 assert w.fn('api/train/resume_authority',{'train':1})[1]
 assert wm['_scores']['rw.run']==0
 assert w.fn('api/train/start',{'train':1})[1]
 for name,args in [('configure_motion',{'train':1,'speed':20,'accel':2.5,'decel':2}),('assign_route',{'train':1,'route':1}),('clear_path',{'train':1})]:
  assert not w.fn('api/train/'+name,args)[1],name
 print('PASS suspend/readiness/resume and bound profile/geometry/service mutation guards.',flush=True)
 # Complete the same focused test with the short and maximum consists.
 for count in (1,64):
  w,wm,wp,wc=world(base,count,suite='physical');steps=run(w,wm,limit=8000)
  assert report(w)['state']=='passed' and report(w)['checks_passed']==18 and report(w)['reloads_verified']==2,report(w)
  assert wm['_scores']['rw.auth']==0 and not w.data['railway:authority'].get('networks',{})
  print('PASS complete physical scenario:',count,'carts,',steps+1,'ticks.',flush=True)

if __name__=='__main__':main()
