"""Atomic handover/recovery invariants over shipped functions; no Minecraft emulation claim."""
import copy,random
from test_authority import make_world,call,process,resources,clients
from world_vm import WorldVM

def setup():
 v=make_world();assert v.fn('api/authority/create')[1];n=v.data['railway:api']['result']['network']
 for r,j in ((1,0),(2,1),(3,0),(4,0),(5,0)):
  assert call(v,'add_resource',n,resource=r,junction=j)
 for p,rs in ((1,[(1,-1),(2,0),(3,-1)]),(2,[(3,-1),(2,1),(1,-1)]),(3,[(4,-1)]),(4,[(3,-1),(4,-1)]),(5,[(2,1),(4,-1)]),(6,[(4,-1),(5,-1)])):
  assert call(v,'add_plan',n,plan=p,requirements=[{'resource':r,'setting':s} for r,s in rs])
 assert call(v,'seal',n)
 for t in range(1,65):assert call(v,'register',n,train=t)
 assert call(v,'request',n,train=1,plan=1);process(v,n)
 assert call(v,'enter',n,train=1,resource=3)
 return v,n

def clone(v):
 w=WorldVM();w.data=copy.deepcopy(v.data);w.score=copy.deepcopy(v.score);return w

class Crash(Exception):pass

def main():
 v,n=setup();before=copy.deepcopy(resources(v,n))
 assert not call(v,'extend',n,train=1,plan=5),'must not change an owned junction setting'
 assert before==resources(v,n) and 'pending' not in clients(v,n)['c1']
 assert call(v,'extend',n,train=1,plan=4)
 ticket=clients(v,n)['c1']['pending']['ticket']
 assert call(v,'extend',n,train=1,plan=4)
 assert clients(v,n)['c1']['pending']['ticket']==ticket
 assert not call(v,'release',n,train=1)
 assert not call(v,'release_unused',n,train=1,resource=1)
 process(v,n)
 assert clients(v,n)['c1']['plan']==4 and resources(v,n)['r3']['occupied']==1
 assert call(v,'release_unused',n,train=1,resource=2)
 assert resources(v,n)['r2']=={'id':2,'junction':1,'owner':0,'occupied':0,'setting':-1}
 assert not call(v,'release_unused',n,train=1,resource=4),'current exit may not be abandoned'
 print('PASS merged authority, occupied overlap, idempotence, locked settings and unused-resource guards.',flush=True)
 # Empty legacy footprint must not orphan a pending extension, including cancellation.
 for cancel in (False,True):
  v,n=setup();assert call(v,'extend',n,train=1,plan=4)
  for r in (1,2):
   assert call(v,'enter',n,train=1,resource=r);assert call(v,'tail_clear',n,train=1,resource=r)
  assert call(v,'tail_clear',n,train=1,resource=3)
  assert clients(v,n)['c1']['state']=='granted' and clients(v,n)['c1']['pending']
  if cancel:
   assert call(v,'cancel_extension',n,train=1);assert clients(v,n)['c1']['state']=='idle'
  else:
   assert call(v,'suspend',n,train=1)
   v.data['railway:authority_work']['ctx']={'network':n,'train':1}
   assert v.fn('internal/authority/resume',{'network':n,'train':1})[1]
   process(v,n);assert clients(v,n)['c1']['plan']==4 and resources(v,n)['r4']['owner']==1
 print('PASS final-tail clearance cannot orphan a queued handover; empty-owner cancel/resume remain coherent.',flush=True)
 # A full entry queue cannot steal the exit or stop its owner from handing over.
 v,n=setup()
 for t in range(2,34):assert call(v,'request',n,train=t,plan=3)
 assert not call(v,'request',n,train=34,plan=3)
 assert call(v,'extend',n,train=1,plan=4);process(v,n)
 assert resources(v,n)['r4']['owner']==1 and clients(v,n)['c2']['state']=='queued'
 assert len(v.data['railway:authority']['networks']['n'+str(n)]['queue'])==32
 print('PASS handover priority remains available under full entry backpressure.',flush=True)
 # Interrupt after each persistent write/removal, reload the saved state and replay.
 base,n=setup();assert call(base,'extend',n,train=1,plan=4)
 final=clone(base);process(final,n);expected=copy.deepcopy(final.data['railway:authority']['networks']['n'+str(n)])
 mutations=[];trace=clone(base);original=trace.cmd
 def collect(line):
  result=original(line)
  if line.startswith(('data modify storage railway:authority networks.','data remove storage railway:authority networks.')):mutations.append(line)
  return result
 trace.cmd=collect;process(trace,n)
 for checkpoint in range(1,len(mutations)+1):
  w=clone(base);orig=w.cmd;seen=[0]
  def interrupt(line):
   result=orig(line)
   if line.startswith(('data modify storage railway:authority networks.','data remove storage railway:authority networks.')):
    seen[0]+=1
    if seen[0]==checkpoint:raise Crash()
   return result
  w.cmd=interrupt
  try:process(w,n)
  except Crash:pass
  else:raise AssertionError(('checkpoint not reached',checkpoint))
  recovered=clone(w);process(recovered,n)
  assert recovered.data['railway:authority']['networks']['n'+str(n)]==expected,(checkpoint,mutations[checkpoint-1])
 print(f'PASS replay after all {len(mutations)} commit write/removal checkpoints, including occupied overlap.',flush=True)
 # Retirement while an extension is committing retains old and partial new claims.
 v,n=setup();assert call(v,'extend',n,train=1,plan=4)
 clients(v,n)['c1']['pending']['state']='granting';resources(v,n)['r4']['owner']=1
 v.data['railway:state']['trains']['t1']['state']='retired';process(v,n)
 assert clients(v,n)['c1']['state']=='suspended' and 'pending' not in clients(v,n)['c1']
 assert clients(v,n)['c1']['last_extension']['state']=='aborted'
 assert resources(v,n)['r3']['occupied']==1 and resources(v,n)['r4']['owner']==1
 # Pre-handover networks are upgraded without changing old owners/tickets.
 v,n=setup();del v.data['railway:authority']['networks']['n'+str(n)]['extensions']
 assert call(v,'extend',n,train=1,plan=4);process(v,n)
 assert resources(v,n)['r3']['occupied']==1
 print('PASS retired-owner retention and lazy legacy-network migration.',flush=True)
 # Invariants across arbitrary operator interleavings, with suspended owners retained.
 v,n=setup();random.seed(1103)
 for step in range(2000):
  t=random.randint(1,10);op=random.choice(('request','extend','cancel_extension','enter','tail_clear','release_unused','release','suspend','resume','process'))
  before=copy.deepcopy(resources(v,n));old=copy.deepcopy(clients(v,n))
  if op=='process':process(v,n)
  elif op=='resume':
   v.data['railway:authority_work']['ctx']={'network':n,'train':t};v.fn('internal/authority/resume',{'network':n,'train':t})
  elif op in ('request','extend'):call(v,op,n,train=t,plan=random.randint(1,6))
  elif op in ('enter','tail_clear','release_unused'):call(v,op,n,train=t,resource=random.randint(1,5))
  else:call(v,op,n,train=t)
  for key,r in resources(v,n).items():
   assert not r['occupied'] or r['owner']>0
   if r['owner']==0:assert r['setting']==-1 and r['occupied']==0
   else:assert clients(v,n)['c'+str(r['owner'])]['state'] in ('granted','suspended')
   if before[key]['owner'] and before[key]['owner']==r['owner']:assert before[key]['setting']==r['setting'],'owned lock changed'
  for key,c in clients(v,n).items():
   if 'pending' in c:assert c['state'] in ('granted','suspended')
  if step%41==0:v.data=copy.deepcopy(v.data);v.score=copy.deepcopy(v.score)
 print('PASS 2,000 handover interleavings: owner/occupancy/setting/pending-state invariants.',flush=True)

if __name__=='__main__':main()
