"""Reservation API invariants. No Minecraft parser, geometry or physics emulation."""
import copy,random
from world_vm import WorldVM

def make_world():
 v=WorldVM();v.score['#base_profile','rw.sys']=1;v.fn('internal/authority/init')
 v.data['railway:state']={'trains':{'t'+str(i):{'state':'stopped'} for i in range(1,129)}}
 return v

def network(v):
 assert v.fn('api/authority/create')[1];n=v.data['railway:api']['result']['network']
 for r,j in ((1,0),(2,1),(3,0),(4,0)):
  assert v.fn('api/authority/add_resource',{'network':n,'resource':r,'junction':j})[1]
 for p,rs in ((1,[(1,-1),(2,0),(3,-1)]),(2,[(3,-1),(2,1),(1,-1)]),(3,[(4,-1)])):
  assert v.fn('api/authority/add_plan',{'network':n,'plan':p,'requirements':[{'resource':r,'setting':s} for r,s in rs]})[1]
 assert v.fn('api/authority/seal',{'network':n})[1]
 for t in range(1,129):assert v.fn('api/authority/register',{'network':n,'train':t})[1]
 return n

def call(v,op,n,**args):return v.fn('api/authority/'+op,dict(network=n,**args))[1]
def resources(v,n):return v.data['railway:authority']['networks']['n'+str(n)]['resources']
def clients(v,n):return v.data['railway:authority']['networks']['n'+str(n)]['clients']
def process(v,n):v.fn('internal/authority/process',{'network':n})

def main():
 v=make_world();n=network(v)
 # Strict IDs and failed definitions cannot alter published data or consume tickets.
 snap=copy.deepcopy(v.data['railway:authority']['networks']['n'+str(n)])
 for t in (0,-1,1.5,129):assert not call(v,'request',n,train=t,plan=1)
 assert snap==v.data['railway:authority']['networks']['n'+str(n)]
 assert not call(v,'add_resource',n,resource=5,junction=0)
 assert call(v,'register',n,train=1) and v.data['railway:api']['result']['ok']==1
 # A cancelled ticket followed by the same plan must not match the stale queue entry.
 assert call(v,'request',n,train=1,plan=1);assert call(v,'cancel',n,train=1)
 assert call(v,'request',n,train=1,plan=1);assert clients(v,n)['c1']['ticket']==2
 process(v,n);assert clients(v,n)['c1']['state']=='queued'
 process(v,n);assert clients(v,n)['c1']['state']=='granted'
 assert call(v,'enter',n,train=1,resource=2)
 assert not call(v,'release',n,train=1)
 assert call(v,'suspend',n,train=1)
 snap=copy.deepcopy(resources(v,n));assert not call(v,'resume',n,train=1)
 assert not call(v,'tail_clear',n,train=1,resource=2)
 assert snap==resources(v,n)
 # A profile mismatch freezes admission/entry/resume without clearing ownership.
 v.score['#base_profile','rw.sys']=2
 assert not call(v,'request',n,train=2,plan=2)
 assert not call(v,'enter',n,train=1,resource=1)
 assert snap==resources(v,n)
 print('PASS strict IDs, immutable definitions, idempotent registration, stale tickets, suspended/unavailable ownership and profile mismatch.',flush=True)
 # The scheduler processes at most one network/head per tick in round-robin order.
 v=make_world();a=network(v);b=network(v)
 assert call(v,'request',a,train=1,plan=1);assert call(v,'request',b,train=2,plan=2)
 v.fn('tick');assert clients(v,a)['c1']['state']=='granted' and clients(v,b)['c2']['state']=='queued'
 v.fn('tick');assert clients(v,b)['c2']['state']=='granted'
 print('PASS actual root-tick bounded network scheduling.',flush=True)
 # Resource ownership invariants under interleaved requests and arbitrary clear order.
 v=make_world();n=network(v);random.seed(901)
 for step in range(1600):
  t=random.randint(1,32);op=random.choice(('request','request','process','enter','tail_clear','release','cancel'))
  before=copy.deepcopy(resources(v,n));state=clients(v,n)['c'+str(t)]['state']
  if op=='process':
   net=v.data['railway:authority']['networks']['n'+str(n)];head=copy.deepcopy(net['queue'][0]) if net['queue'] else None
   process(v,n)
   if head and clients(v,n)['c'+str(head['train'])]['state']=='queued':assert before==resources(v,n),'denial partially claimed resources'
  elif op=='request':call(v,op,n,train=t,plan=random.randint(1,3))
  elif op in ('enter','tail_clear'):call(v,op,n,train=t,resource=random.randint(1,4))
  else:call(v,op,n,train=t)
  for r in resources(v,n).values():
   assert not r['occupied'] or r['owner']>0
   assert r['owner']>=0 and r['occupied'] in (0,1)
   if r['owner']==0:assert r['occupied']==0 and r['setting']==-1
   if r['owner']>0:assert clients(v,n)['c'+str(r['owner'])]['state'] in ('granting','granted')
  if step%23==0:v.data=copy.deepcopy(v.data);v.score=copy.deepcopy(v.score)
 print('PASS 1,600 interleaved operations: no partial denial, no ownerless occupancy, exclusive locks and persisted state copies.',flush=True)
 # Interrupted commit replays only its own unoccupied writes; unexplained self-ownership is blocked.
 for replay in (False,True):
  v=make_world();n=network(v);assert call(v,'request',n,train=1,plan=1)
  resources(v,n)['r1']['owner']=1
  if replay:clients(v,n)['c1']['state']='granting'
  process(v,n)
  assert clients(v,n)['c1']['state']==('granted' if replay else 'queued')
  assert resources(v,n)['r2']['owner']==int(replay)
 print('PASS journal replay and stale self-ownership rejection.',flush=True)
 # Retirement/disappearance stops admission without freeing a saved partial grant.
 v=make_world();n=network(v);assert call(v,'request',n,train=1,plan=1)
 clients(v,n)['c1']['state']='granting';resources(v,n)['r1']['owner']=1
 v.data['railway:state']['trains']['t1']['state']='retired';process(v,n)
 assert clients(v,n)['c1']['state']=='suspended' and resources(v,n)['r1']['owner']==1
 assert resources(v,n)['r2']['owner']==0
 assert not call(v,'request',n,train=1,plan=1)
 # Temporary cleanup checks both namespace kind and owning task; live networks survive.
 live=copy.deepcopy(v.data['railway:authority']['networks']['n'+str(n)])
 v.data['railway:authority_work']['create']={'kind':'test','task':7}
 assert v.fn('internal/authority/create',{'kind':'test','task':7})[1]
 temp=v.score['#au_id','rw.sys']
 v.data['railway:tasks']={'tasks':{'t7':{'authority_network':temp},'t8':{'authority_network':n},'t9':{'authority_network':temp}}}
 v.fn('internal/tasks/authority_cleanup',{'task':8});v.fn('internal/tasks/authority_cleanup',{'task':9})
 assert v.data['railway:authority']['networks']['n'+str(n)]==live
 assert 'n'+str(temp) in v.data['railway:authority']['networks']
 v.fn('internal/tasks/authority_cleanup',{'task':7})
 assert 'n'+str(temp) not in v.data['railway:authority']['networks']
 assert v.data['railway:authority']['networks']['n'+str(n)]==live
 print('PASS retired partial-commit retention and task-owned cleanup isolation.',flush=True)
 # Execute the actual in-game scenario functions, including the public-write lease
 # and cancellation while logical resources/queues are held. No manual checklist.
 from test_backend import compiled_fixture,world,report,tick
 base=compiled_fixture()
 for prefix in (0,7,20,23,26):
  v,m,p,c=world(base,20);v.data['railway:tasks']['tasks']['t1']['report']['stage']=14
  v.fn('internal/tasks/authority_init',{'task':1})
  for i in range(prefix):
   v.score['#task_action','rw.sys']=1
   ctx={'task':1,'network':v.data['railway:tasks']['tasks']['t1']['authority_network'],'case':i}
   v.data.setdefault('railway:authority_test',{})['ctx']=ctx
   v.fn('internal/tasks/authority_case',ctx)
   assert report(v)['state']!='failed',(i,report(v))
  if prefix==26:assert len(report(v)['checks'])==26
  v.switch(p);assert v.fn('api/task/cancel',{'task':1})[1]
  tick(v,m)
  assert report(v)['state']=='cancelled'
  assert not v.data['railway:authority']['networks']
 print('PASS all 26 authority scenarios, test-write lease and cancellation cleanup at five checkpoints.',flush=True)
 from test_backend import run
 for count in (1,20,64):
  v,m,p,c=world(base,count,suite='authority')
  if count==20:
   v.switch(m);v.score['@s','rw.vel']=3000
  elapsed=run(v,m,limit=150)
  assert report(v)['state']=='passed' and report(v)['checks_passed']==26
  assert report(v)['scope']=='authority' and v.reloads==2
  assert not v.data['railway:authority']['networks']
  assert v.score['@s','rw.run']==v.score['@s','rw.vel']==0
 print('PASS focused 1/20/64-cart entry, moving-start braking, two reloads and restored held service.',flush=True)




if __name__=='__main__':main()
