"""Immutable service variants and authority envelope compatibility over shipped commands."""
import copy
from test_backend import compiled_fixture,world,tick,report,run

def finish_job(v):
 for _ in range(2000):
  if 'active_job' not in v.data['railway:routes']:return
  v.fn('internal/routes/worker')
 raise AssertionError('profile compile timeout')

def variant(v,**args):
 data=dict(route=1,speed=7.5,accel=2.5,decel=2.5,dwell=30);data.update(args)
 assert v.fn('api/route/reprofile',data)[1],v.data['railway:api']
 dest=v.data['railway:api']['result']['route'];finish_job(v)
 obj=v.data['railway:routes']['routes']['r'+str(dest)];assert obj['state']=='ready',obj
 return dest,obj

def main():
 base=compiled_fixture();source=copy.deepcopy(base.data['railway:routes']['routes']['r1'])
 # Old station registrations can disappear/change; copied snapshots still define the new route.
 base.data['railway:stations']['stations']={}
 base.data['railway:route_work']['path_request']={'path':999}
 dest,obj=variant(base,speed=20,accel=3.2,decel=2.2,dwell=1)
 assert [(s['station'],s['sample']) for s in obj['stops']]==[(s['station'],s['sample']) for s in source['stops']]
 assert obj['geometry']==1 and obj['count']==source['count']
 assert obj['stops'][0]['center_braking_point']!=source['stops'][0]['center_braking_point']
 assert obj['cruise']==20000000//base.data['railway:geometry']['paths']['p1']['metadata']['speed_factor'] and obj['accel']==60 and obj['brake']==40
 assert obj['cache'].startswith('p1_g1_') and obj['cache']!=source['cache']
 assert base.data['railway:routes']['routes']['r1']==source
 assert base.score['#speed_factor','rw.sys']==base.score['#base_factor','rw.sys']
 for extra in ({'route':1.5},{'route':0},{'route':999},{'speed':21},{'dwell':0}):
  n=base.data['railway:routes']['next_id'];args=dict(route=1,speed=7.5,accel=2.5,decel=2.5,dwell=30);args.update(extra)
  assert not base.fn('api/route/reprofile',args)[1],extra
  assert base.data['railway:routes']['next_id']==n and 'active_job' not in base.data['railway:routes']
 print('PASS immutable station snapshots, canonical source IDs, rate rounding, directed geometry cache keys and invalid profile rejection.',flush=True)
 # Use a real-source bound checkpoint, preserving task authorization for API mutations.
 base=compiled_fixture();v,m,p,c=world(base,20,suite='physical');run(v,m,until=lambda v:report(v)['stage']==23)
 v.switch(p);v.score['#task_action','rw.sys']=1
 good,_=variant(v);fast,_=variant(v,speed=20);weak,_=variant(v,decel=2)
 for route in (fast,weak):
  saved=copy.deepcopy(m);registry=copy.deepcopy(v.data['railway:state']['trains']['t1'])
  assert not v.fn('api/train/assign_route',{'train':1,'route':route})[1]
  assert m==saved and v.data['railway:state']['trains']['t1']==registry
 assert v.fn('api/train/assign_route',{'train':1,'route':good})[1]
 assert m['_scores']['rw.auth']>0 and m['_scores']['rw.route']==good and m['_scores']['rw.run']==0
 assert v.fn('api/train/clear_route',{'train':1})[1]
 assert m['_scores']['rw.auth']>0 and m['_scores']['rw.route']==0
 print('PASS matching bound service assign/clear retains authority; excessive speed and weak braking reject before mutation.',flush=True)
 # Both independent speed caps must coexist: authority stops before a farther station.
 v,m,p,c=world(base,20,suite='physical');run(v,m,until=lambda v:report(v)['stage']==26)
 v.switch(m);v.score['#task_action','rw.sys']=1;n=v.score['@s','rw.auth'];net=v.data['railway:authority']['networks']['n'+str(n)];length=net['layout']['length']
 peer=v.data['railway:tasks']['tasks']['t1']['physical_peer'];pos=v.score['@s','rw.pos'];index=pos*8//length;blocked=(index+2)%8
 plan=net['layout']['intervals'][blocked]['rolling_plan'];resource=net['layout']['intervals'][blocked]['resource']
 assert v.fn('api/authority/request',{'network':n,'train':peer,'plan':plan})[1]
 v.fn('internal/authority/process',{'network':n})
 assert net['clients']['c'+str(peer)]['state']=='granted'
 assert v.fn('api/authority/enter',{'network':n,'train':peer,'resource':resource})[1]
 def motion():
  v.switch(m);v.origin=m['Pos'].copy();v.score['#tick','rw.sys']+=1;v.fn('internal/movement/tick');v.fn('internal/authority/process',{'network':n})
 for _ in range(2000):
  motion()
  if v.score['@s','rw.authwait']==1:break
 else:raise AssertionError('service did not wait for authority')
 assert v.score['@s','rw.route']>0 and v.score['@s','rw.station']==1 and v.score['@s','rw.remain']>0
 target=(net['layout']['intervals'][blocked]['start']-8000)%length
 assert v.score['@s','rw.pos']==target
 saved=(v.score['@s','rw.pos'],v.score['@s','rw.remain'],v.score['@s','rw.stopidx'])
 for _ in range(20):motion();assert saved==(v.score['@s','rw.pos'],v.score['@s','rw.remain'],v.score['@s','rw.stopidx'])
 assert v.fn('api/authority/tail_clear',{'network':n,'train':peer,'resource':resource})[1]
 assert v.fn('api/authority/release',{'network':n,'train':peer})[1]
 for _ in range(3000):
  motion()
  if v.score['@s','rw.station']==2:break
 else:raise AssertionError('service did not reach station after authority grant')
 assert v.score['@s','rw.remain']==0 and v.score['@s','rw.pos']==(100000+19*13000//2)%length
 assert c[-1]['Items'][0]['count']==13
 print('PASS concurrent service/authority speed caps: exact boundary wait retains station target, then auto-resumes to exact train-center station.',flush=True)
 # A persisted v1 layout stays usable without rewriting its immutable definitions.
 v,m,p,c=world(base,20,suite='physical');run(v,m,until=lambda v:report(v)['stage']==18)
 v.switch(m);n=v.score['@s','rw.auth'];net=v.data['railway:authority']['networks']['n'+str(n)];net['layout']['version']=1
 for interval in net['layout']['intervals']:interval.pop('rolling_plan')
 for _ in range(30):tick(v,m)
 assert report(v)['state']!='failed' and v.score['@s','rw.run']==1
 print('PASS legacy v1 physical layout remains readable and holds safely without migration.',flush=True)

if __name__=='__main__':main()
