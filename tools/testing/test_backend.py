"""Run: python tools/testing/test_backend.py (stdlib only).
Executes the shipped functions in a deliberately limited command VM, not Minecraft.
"""
from pathlib import Path
import copy,sys,random
from world_vm import WorldVM

def compiled_fixture():
 v=WorldVM()
 for k,val in {'#thousand':1000,'#two':2,'#eight':8,'#sixteen':16,'#base_profile':1,'#profile':1,'#negative':-1,'#fifty':50,'#fivehundred':500,'#epoch':1,'#tick':0}.items():v.score[k,'rw.sys']=val
 v.score['#offset','rw.dev']=13;v.score['#ten','rw.dev']=10
 for fn in ('graph','routes','geometry','tasks','traffic','authority','conflicts'):v.fn('internal/'+fn+'/init')
 v.fn('api/graph/create');graph=v.score['#g_id','rw.sys']
 v.data['railway:branch_fixture']={'graph':graph,'profile':1}
 v.fn('dev/internal/branch_graph');v.fn('dev/internal/branch_edge_data',{'graph':graph,'profile':1})
 p=v.find(graph,1,1,[4,3]);assert p['state']=='ready'
 v.fn('api/path/compile_geometry',{'path':1})
 while 'active_job' in v.data['railway:geometry']:v.fn('internal/geometry/worker')
 meta=v.data['railway:geometry']['paths']['p1']['metadata'];assert meta['count']==1812
 for k,val in {'#base_length':1598,'#base_fine':1598000,'#base_factor':2499,'#base_max':8003}.items():v.score[k,'rw.sys']=val
 v.fn('internal/geometry/restore_base')
 v.data['railway:stations']={'stations':{'s1':{'sample':100,'profile':1,'geometry':1},'s2':{'sample':1000,'profile':1,'geometry':1}}}
 assert v.fn('api/route/create_path',{'path':1,'stops':[1,2],'speed':7.5,'accel':2.5,'decel':2.5,'dwell':100})[1]
 while 'active_job' in v.data['railway:routes']:v.fn('internal/routes/worker')
 assert v.data['railway:routes']['routes']['r1']['state']=='ready'
 return v

def world(base,count=20,suite="start",*,train=1,task_next=0,origin=None,progress=400000):
 origin=[0,64,0] if origin is None else list(origin)
 v=WorldVM();v.data=copy.deepcopy(base.data);v.score=copy.deepcopy(base.score)
 meta=v.data['railway:geometry']['paths']['p1']['metadata']
 marker={'id':'minecraft:marker','UUID':[1,2,3,4],'Tags':['railway.active','railway.controller'],'Pos':origin.copy(),'data':{'path_geometry':copy.deepcopy(meta)},'_scores':{'rw.train':train,'rw.count':count,'rw.geom':1,'rw.pos':progress,'rw.phase':progress//1000,'rw.vel':0,'rw.run':0,'rw.epoch':1,'rw.override':0,'rw.emerg':0,'rw.signal':0,'rw.recover':0,'rw.traffic':0,'rw.route':1}}
 player={'id':'minecraft:player','UUID':[4,5,6,7],'gamemode':'creative','Pos':origin.copy(),'Tags':[]}
 carts=[];members=[]
 for i in range(count):
  uid=[10+i,0,0,1];members.append({'uuid':uid,'index':i})
  e={'id':'minecraft:chest_minecart' if i==count-1 else 'minecraft:minecart','UUID':uid,'Pos':origin.copy(),'Tags':['railway.cart'],'_scores':{'rw.train':train,'rw.car':i}}
  if i==count-1:e['Items']=[{'Slot':0,'id':'minecraft:diamond','count':13}]
  carts.append(e)
 v.entities=[marker,player]+carts
 v.data['railway:state']={'next_train':train,'trains':{'t'+str(train):{'controller':marker['UUID'],'carts':members,'state':'stopped','route':1,'service_route':1}}}
 v.switch(marker);v.fn('internal/geometry/prepare_controller');v.fn('internal/movement/ensure_motion');v.fn('internal/recovery/ensure');v.fn('internal/routes/assign_controller',{'id':train,'route':1})
 v.data['railway:tasks']['next_id']=task_next
 v.switch(player);assert v.fn('api/test/'+suite,{'train':train})[1],v.data.get('railway:api')
 return v,marker,player,carts

def tick(v,m):
 v.switch(m);v.origin=m['Pos'].copy();v.score['#tick','rw.sys']+=1
 v.fn('internal/movement/tick')
 if 'active_job' in v.data['railway:routes']:v.fn('internal/routes/worker')
 if 'active_job' in v.data['railway:graph']:v.fn('internal/path/worker')
 if 'active_job' in v.data['railway:geometry']:v.fn('internal/geometry/worker')
 if 'active_job' in v.data.get('railway:conflicts',{}):v.fn('internal/conflicts/worker')
 if 'active' in v.data['railway:tasks']:v.fn('internal/tasks/tick')

def run(v,m,limit=8000,until=None):
 for i in range(limit):
  tick(v,m)
  if until and until(v):return i
  if 'active' not in v.data['railway:tasks']:return i
 raise AssertionError(('timeout',v.data['railway:tasks']['tasks']['t1']['report']))

def report(v):return v.data['railway:tasks']['tasks']['t1']['report']

def traffic_checks(base):
 random.seed(55)
 for count in (1,20,64):
  v,m,p,c=world(base,count);v.data['railway:tasks'].pop('active');v.switch(m)
  v.score['@s','rw.route']=0;v.score['@s','rw.auto']=0;v.score['@s','rw.station']=0
  v.fn('internal/geometry/prepare_controller');v.fn('internal/traffic/enable_controller')
  blocks=v.data['railway:traffic']['paths']['p1']['blocks'];length=v.score['#fine_length','rw.sys']
  for _ in range(100):
   pos=random.randrange(length);v.score['@s','rw.pos']=pos
   v.fn('internal/traffic/update')
   rear=pos-(count-1)*13000-5000;front=pos+5000
   for b in blocks.values():
    expected=any(b['start']+shift*length<=front and b['end']+shift*length>rear for shift in (-1,0,1))
    assert b['owner']==int(expected),(count,pos,b,expected)
  # Seven deceleration profiles at the maximum normal cruise speed.
  for brake in range(40,101,10):
   for b in blocks.values():b.update(owner=0,external=0,external_owner=0)
   for key,val in {'rw.pos':300000,'rw.vel':0,'rw.run':1,'rw.emerg':0,'rw.signal':0,'rw.override':0,'rw.brake':brake,'rw.cruise':v.score['#max_velocity','rw.sys']}.items():v.score['@s',key]=val
   blocked=(300000*8//length+2)%8;blocks['b'+str(blocked)]['external']=1
   target=(blocks['b'+str(blocked)]['start']-5000)%length
   for step in range(2000):
    v.fn('internal/traffic/update');v.score['#valid','rw.sys']=1
    v.fn('internal/movement/integrate',{'id':1})
    assert v.score['@s','rw.run']==1,('unexpected hard fault',count,brake,step)
    if v.score['@s','rw.vel']==0 and v.score['@s','rw.pos']==target:break
   else:raise AssertionError(('did not stop',count,brake))
   assert v.fn('internal/traffic/set_external',{'geometry':1,'block':blocked,'occupied':0,'token':0})[1]
   v.fn('internal/traffic/update');v.fn('internal/movement/integrate',{'id':1})
   assert v.score['@s','rw.vel']>0
  print('PASS traffic footprint wrap/tail-clear and seven maximum-speed braking profiles:',count,'carts',flush=True)
 # A newly introduced obstacle inside the envelope must fault and hard-hold.
 for b in blocks.values():b.update(owner=0,external=0,external_owner=0)
 blocked=2;b=blocks['b2'];b['external']=1
 v.score['@s','rw.pos']=b['start']-5001;v.score['@s','rw.vel']=v.score['#max_velocity','rw.sys']
 v.fn('internal/traffic/update');v.score['#valid','rw.sys']=1
 v.fn('internal/movement/integrate',{'id':1})
 assert v.score['@s','rw.vel']==v.score['@s','rw.run']==0
 print('PASS unexpected obstacle hard-hold.',flush=True)


def main():
 base=compiled_fixture();print('PASS actual directed geometry and service/profile compilation.',flush=True)
 for count in (1,20,64):
  v,m,p,c=world(base,count)
  elapsed=run(v,m)
  assert report(v)['state']=='passed',(count,elapsed,report(v),m['_scores'])
  assert len(report(v)['checks'])==52 and report(v)['checks_passed']==52 and report(v)['suite']==22,report(v)
  assert not v.data['railway:authority']['networks']
  assert v.reloads==5
  assert v.score['@s','rw.run']==0 and v.score['@s','rw.vel']==0
  assert v.score['@s','rw.route']==1 and v.score['@s','rw.traffic']==0
  assert c[-1]['Items'][0]['count']==13
  assert all(b['owner']==b['external']==b['external_owner']==0 for b in v.data['railway:traffic']['paths']['p1']['blocks'].values())
  assert 'cargo' not in v.data['railway:tasks']['tasks']['t1']
  print(f'PASS complete actual task state machine with {count} carts: {elapsed+1} ticks, five reloads, 52 checks, restored held service and clean occupancy.',flush=True)
 # Stop/preemption and explicit cancellation have the same journaled cleanup path.
 for phase in (0,4,7,12):
  v,m,p,c=world(base,20)
  if phase:run(v,m,until=lambda v:report(v)['stage']==phase)
  v.switch(p);assert v.fn('api/task/cancel',{'task':1})[1]
  run(v,m,limit=5)
  assert report(v)['state']=='cancelled' and v.score['@s','rw.run']==v.score['@s','rw.vel']==0
  assert all(b['external']==0 for b in v.data['railway:traffic']['paths']['p1']['blocks'].values())
  print('PASS cancellation cleanup in stage',phase,flush=True)
 v,m,p,c=world(base)
 v.switch(p);assert not v.fn('api/train/start',{'train':1})[1]
 run(v,m,limit=5);assert report(v)['state']=='cancelled'
 for command,args in [('api/train/rebuild',{'train':1,'normal':19,'chest':1}),('api/train/stop',{'train':1}),('api/train/emergency_stop',{'train':1})]:
  v,m,p,c=world(base);v.switch(p);result=v.fn(command,args)
  assert result[1] == (not command.endswith('rebuild'))
  run(v,m,limit=5);assert report(v)['state']=='cancelled'
 v,m,p,c=world(base);v.entities.remove(m);v.fn('internal/tasks/tick')
 assert report(v)['state']=='suspended'
 v.entities.append(m);v.switch(p);v.fn('api/task/cancel',{'task':1});run(v,m,limit=5)
 assert report(v)['state']=='cancelled' and 'suspension_reason' not in report(v)
 print('PASS manual preemption, stop priority and unavailable-controller suspension.',flush=True)
 # Inventory changes and absent members fail without copying, replacing or deleting carts.
 for failure in ('cargo','missing','pose'):
  v,m,p,c=world(base)
  if failure=='cargo':c[-1]['Items'][0]['count']=12
  if failure=='missing':v.entities.remove(c[0])
  if failure=='pose':
   original=v.cmd
   def ignored_teleport(line):return (1,True) if line.startswith('teleport @s ') else original(line)
   v.cmd=ignored_teleport
  run(v,m,limit=40)
  assert report(v)['state']=='failed',(failure,report(v))
  assert len(c)==20
  if failure=='cargo':assert c[-1]['Items'][0]['count']==12
  if failure=='missing':assert report(v)['needs_manual']==1
  print('PASS failure detection without cargo reconstruction:',failure,flush=True)
 # The internal adapter protects task-owned occupancy against operator overwrites.
 v,m,p,c=world(base)
 run(v,m,until=lambda v:report(v)['stage']==7)
 block=v.data['railway:tasks']['tasks']['t1']['external_block'];assert block>=0
 before=copy.deepcopy(v.data['railway:traffic']['paths']['p1']['blocks'])
 assert not v.fn('internal/traffic/set_external',{'geometry':1,'block':block,'occupied':0,'token':0})[1]
 assert before==v.data['railway:traffic']['paths']['p1']['blocks']
 print('PASS occupancy ownership protection.',flush=True)
 v,m,p,c=world(base);v.data['railway:state']['trains']['t1']['state']='faulted'
 v.switch(m);v.origin=m['Pos'];v.fn('internal/tasks/tick')
 assert report(v)['state']=='failed'
 print('PASS immediate runtime fault report.',flush=True)
 traffic_checks(base)
 print('Offline suite complete; Minecraft parsing, riders and rendering remain in-game checks.',flush=True)


if __name__=='__main__':main()
