"""Reservation-before-placement, denial and partial-placement retention using actual APIs."""
import copy
from test_backend import compiled_fixture,world

def candidate(v,count=20,train=2):
 marker={'id':'minecraft:marker','UUID':[800,train,0,1],'Tags':['railway.controller'],'Pos':[0,84,0],'_scores':{'rw.train':train}}
 carts=[];members=[]
 for i in range(count):
  uid=[1000+train,i,0,1];e={'id':'minecraft:chest_minecart' if i==count-1 else 'minecraft:minecart','UUID':uid,'Tags':['railway.cart'],'Pos':[2*i,84,0],'_scores':{'rw.train':train,'rw.car':i}}
  if i==count-1:e['Items']=[{'Slot':0,'id':'minecraft:diamond','count':7}]
  carts.append(e);members.append({'uuid':uid,'index':i})
 v.entities.extend([marker]+carts);v.data['railway:state']['trains']['t'+str(train)]={'id':train,'controller':marker['UUID'],'state':'unassigned','carts':members}
 return marker,carts

def setup(base):
 v,m,p,c=world(base,20);v.data['railway:tasks'].pop('active');v.switch(m);v.origin=m['Pos'].copy();v.fn('internal/movement/tick');v.switch(p)
 assert v.fn('api/train/clear_route',{'train':1})[1]
 assert v.fn('api/authority/create')[1];n=v.data['railway:api']['result']['network']
 for i in range(1,9):assert v.fn('api/authority/add_resource',dict(network=n,resource=i,junction=0))[1]
 assert v.fn('api/authority/compile_loop',dict(network=n,path=1,resources=list(range(1,9)),first_plan=1,count=20,speed=7.5,decel=2.5))[1]
 assert v.fn('api/authority/seal',{'network':n})[1]
 assert v.fn('api/train/bind_authority',{'train':1,'network':n})[1]
 v.fn('internal/authority/process',{'network':n});v.switch(m);v.fn('internal/physical/update');v.switch(p)
 pm,pc=candidate(v);section=(m['_scores']['rw.pos']*8//1812000+4)%8
 return v,m,p,c,n,pm,pc,section

def main():
 base=compiled_fixture()
 v,m,p,c,n,pm,pc,section=setup(base);net=v.data['railway:authority']['networks']['n'+str(n)]
 # A denied overlapping admission leaves every cart where it was and claims nothing.
 before=[e['Pos'].copy() for e in [pm]+pc]
 occupied=m['_scores']['rw.pos']*8//1812000
 assert not v.fn('api/train/deploy',{'train':2,'network':n,'section':occupied})[1]
 assert v.data['railway:api']['result']['ok']==0
 assert [e['Pos'] for e in [pm]+pc]==before and not any(x['owner']==2 for x in net['resources'].values())
 # Consume the cancelled stale head as the regular bounded worker would.
 v.fn('internal/authority/process',{'network':n})
 assert v.fn('api/train/deploy',{'train':2,'network':n,'section':section})[1],v.data['railway:api']
 assert pm['_scores']['rw.run']==0 and pm['_scores']['rw.auth']==n and pm['Pos']==m['Pos']
 assert pc[-1]['Items'][0]['count']==7 and c[-1]['Items'][0]['count']==13
 assert v.data['railway:state']['trains']['t2']['deployment']['state']=='ready'
 assert [e['UUID'] for e in pc]==[x['uuid'] for x in v.data['railway:state']['trains']['t2']['carts']]
 third,tc=candidate(v,1,3);saved=[e['Pos'].copy() for e in [third]+tc];leases=copy.deepcopy(net['resources'])
 assert not v.fn('api/train/deploy',{'train':3,'network':n,'section':section})[1]
 assert [e['Pos'] for e in [third]+tc]==saved and net['resources']==leases
 print('PASS denied overlap acquires nothing; public deployment preserves both chest inventories/UUIDs; third controller rejects before placement.',flush=True)
 for damage in ('missing_member','wrong_controller','missing_controller','passenger','legacy_v1'):
  v,m,p,c,n,pm,pc,section=setup(base);net=v.data['railway:authority']['networks']['n'+str(n)]
  if damage=='missing_member':v.entities.remove(pc[0])
  if damage=='wrong_controller':pm['UUID']=[0,0,0,0]
  if damage=='missing_controller':v.data['railway:state']['trains']['t2'].pop('controller')
  if damage=='passenger':pc[0]['Passengers']=[p]
  if damage=='legacy_v1':net['layout']['version']=1
  saved=[e['Pos'].copy() for e in [pm]+pc];leases=copy.deepcopy(net['resources'])
  assert not v.fn('api/train/deploy',{'train':2,'network':n,'section':section})[1],damage
  assert v.data['railway:api']['result']['ok']==0
  assert [e['Pos'] for e in [pm]+pc]==saved and net['resources']==leases,damage
 print('PASS missing UUID member, wrong controller, passenger and legacy single-controller layout reject without relocating entities or freeing leases.',flush=True)
 for helper in ('internal/physical/deploy_commit','internal/movement/move_members'):
  v,m,p,c,n,pm,pc,section=setup(base);v.programs[helper]=[];saved=[e['Pos'].copy() for e in pc]
  assert not v.fn('api/train/deploy',{'train':2,'network':n,'section':section})[1]
  assert v.data['railway:api']['result']['ok']==0
  net=v.data['railway:authority']['networks']['n'+str(n)]
  assert net['clients']['c2']['state']=='granted' and any(x['owner']==2 for x in net['resources'].values())
  assert v.data['railway:state']['trains']['t2']['deployment']['state']=='placing'
  assert [e['Pos'] for e in pc]==saved and pc[-1]['Items'][0]['count']==7
 print('PASS non-executing placement retains its granted authority and placing journal; no cart is moved/reconstructed and no false success is returned.',flush=True)

if __name__=='__main__':main()
