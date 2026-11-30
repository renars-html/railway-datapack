"""Bounded two-real-controller scenarios over shipped functions; Minecraft gate still required."""
import copy
from test_backend import compiled_fixture,world
from test_physical import clone_world

def clone_fleet(v):
 w,m,p,c=clone_world(v)
 return w,m,p,[e for e in c if e['_scores']['rw.train']==1]

def report(v,task=1):return v.data['railway:tasks']['tasks']['t'+str(task)]['report']
def tick_all(v):
 v.switch(None);v.score['#tick','rw.sys']+=1
 for e in list(v.entities):
  if 'railway.active' not in e.get('Tags',[]):continue
  v.switch(e);v.origin=e['Pos'].copy();v.fn('internal/movement/tick')
 if 'active_job' in v.data['railway:routes']:v.fn('internal/routes/worker')
 if 'active' in v.data['railway:tasks']:v.fn('internal/tasks/tick')
def complete(v,limit=3500):
 for t in range(limit):
  tick_all(v)
  if 'active' not in v.data['railway:tasks']:return t+1
 raise AssertionError(v.data['railway:tasks']['active'])
def network(v):return next(iter(v.data['railway:authority']['networks'].values()))
def held_peer(v):
 n=network(v);peer=report(v)['peer']
 return {k:copy.deepcopy(o) for k,o in n['resources'].items() if o['owner']==peer}

def main():
 base=compiled_fixture();v,m,p,c=world(base,20,suite='fleet');saved={32:clone_fleet(v)}
 for elapsed in range(3500):
  tick_all(v);stage=report(v)['stage']
  if stage not in saved and 'active' in v.data['railway:tasks']:saved[stage]=clone_fleet(v)
  if 'active' not in v.data['railway:tasks']:break
 else:raise AssertionError(report(v))
 assert report(v)['state']=='passed' and report(v)['checks_passed']==12 and report(v)['suite']==20,report(v)
 assert report(v)['reloads_verified']==1 and v.reloads==1
 assert not v.data['railway:authority'].get('networks',{}) and v.data['railway:tasks']['fleet_pool']['ready']==1
 assert len([e for e in v.entities if 'railway.active' in e.get('Tags',[])])==1
 assert c[-1]['Items'][0]['count']==13
 print('PASS two real 20-cart controllers: exact following stop, reload intent, automatic restart, tail transfer, full shared lap, held restoration and reusable peer pool;',elapsed+1,'ticks.',flush=True)
 # Repeat the actual public command; neither a replacement peer nor another 20 carts may appear.
 peer=report(v)['peer'];uids=[e['UUID'].copy() for e in v.entities];next_train=v.data['railway:state']['next_train']
 v.switch(p);assert v.fn('api/test/fleet',{'train':1})[1];task=v.data['railway:api']['result']['task'];complete(v)
 assert report(v,task)['state']=='passed' and report(v,task)['peer']==peer,report(v,task)
 assert [e['UUID'] for e in v.entities]==uids and v.data['railway:state']['next_train']==next_train
 print('PASS repeated acceptance reuses the same peer UUIDs and train ID without entity/cargo duplication.',flush=True)
 for stage in range(32,39):
  w,wm,wp,wc=clone_fleet(saved[stage][0]);w.switch(wp);assert w.fn('api/task/cancel',{'task':1})[1];complete(w,10)
  assert report(w)['state']=='cancelled' and not w.data['railway:authority'].get('networks',{}),(stage,report(w))
  assert wm['_scores']['rw.run']==0 and wm['_scores']['rw.auth']==0 and wc[-1]['Items'][0]['count']==13
 print('PASS cancellation at every two-train stage preserves cargo, stops both and parks only the validated test peer.',flush=True)
 for damage in ('primary_member','peer_member','peer_origin','peer_rider'):
  w,wm,wp,wc=clone_fleet(saved[34][0]);peer=report(w)['peer'];pm=next(e for e in w.entities if e.get('_scores',{}).get('rw.train')==peer and 'railway.controller' in e.get('Tags',[]))
  pc=[e for e in w.entities if e.get('_scores',{}).get('rw.train')==peer and 'railway.cart' in e.get('Tags',[])];owners=held_peer(w)
  if damage=='primary_member':w.entities.remove(wc[0])
  if damage=='peer_member':w.entities.remove(pc[0])
  if damage=='peer_origin':pm['Pos'][0]+=1
  if damage=='peer_rider':
   pc[0]['Passengers']=[wp];w.switch(wp);w.fn('api/task/cancel',{'task':1})
  complete(w,300)
  assert report(w)['state']=='failed' and report(w)['physical_cleanup_pending']==1,(damage,report(w))
  assert owners=={k:network(w)['resources'][k] for k in owners},damage
  if damage=='primary_member':w.entities.append(wc[0])
  if damage=='peer_member':w.entities.append(pc[0])
  if damage=='peer_origin':pm['Pos'][0]-=1
  if damage=='peer_rider':pc[0].pop('Passengers')
  w.switch(wp);assert w.fn('api/task/cleanup',{'task':1})[1],(damage,w.data['railway:api'],report(w))
  assert not w.data['railway:authority'].get('networks',{}) and w.data['railway:tasks']['fleet_pool']['ready']==1
  assert wc[-1]['Items'][0]['count']==13
 print('PASS missing members, changed peer origin and unexpected rider retain all peer leases; exact-UUID repairs allow explicit cleanup.',flush=True)
 # A manual edit to the peer must preempt the same task lease as editing the primary.
 w,wm,wp,wc=clone_fleet(saved[33][0]);w.switch(wp);assert not w.fn('api/train/start',{'train':report(w)['peer']})[1];complete(w,10)
 assert report(w)['state']=='cancelled'
 # Candidate/third deployment and invalid macro inputs cannot relocate carts or allocate new clients.
 w,wm,wp,wc=clone_fleet(saved[33][0]);w.switch(wp);w.score['#task_action','rw.sys']=1;n=w.data['railway:tasks']['tasks']['t1']['authority_network']
 for data in ({'train':report(w)['peer'],'network':n,'section':0},{'train':999,'network':n,'section':0},{'train':1,'network':n,'section':1.5},{'train':1,'network':n,'section':8}):
  before=copy.deepcopy(w.entities);leases=copy.deepcopy(network(w));assert not w.fn('api/train/deploy',data)[1]
  assert w.entities==before and network(w)==leases
 print('PASS peer task preemption and invalid/already-active deployment reject without relocating entities or changing leases.',flush=True)
 # Short consist plus the 20-cart peer exercises independent cart counts.
 w,wm,wp,wc=world(base,1,suite='fleet');steps=complete(w)
 assert report(w)['state']=='passed' and report(w)['checks_passed']==12,report(w)
 print('PASS independent 1-cart and 20-cart controllers;',steps,'ticks.',flush=True)
 # The small fixture cannot admit two 64-cart envelopes; fail before peer creation.
 w,wm,wp,wc=world(base,64,suite='fleet');size=len(w.entities);complete(w,10)
 assert report(w)['state']=='failed' and 'half' in report(w)['error'] and len(w.entities)==size,report(w)
 assert not w.data['railway:authority'].get('networks',{}) and wm['_scores']['rw.route']==1
 print('PASS insufficient 64-cart loop capacity rejects before peer creation; original service/cargo restored.',flush=True)

if __name__=='__main__':main()
