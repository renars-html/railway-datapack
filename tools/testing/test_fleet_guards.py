"""Non-executing helpers must fail promptly and never free unparked physical ownership."""
from test_backend import compiled_fixture,world
from test_fleet import tick_all,complete,report,clone_fleet

def main():
 base=compiled_fixture()
 v,m,p,c=world(base,20,suite='fleet');v.programs['internal/tasks/fleet_build']=[];tick_all(v)
 assert report(v)['state']=='failed' and 'active' not in v.data['railway:tasks']
 assert not v.data['railway:authority'].get('networks',{})
 print('PASS non-executing fleet preparation fails in one tick with held original service and no leaked test network.',flush=True)
 v,m,p,c=world(base,20,suite='fleet');tick_all(v);assert report(v)['stage']==33
 for helper in ('fleet_park_position','fleet_empty_cart','physical_cleanup_check'):
  w,wm,wp,wc=clone_fleet(v);key='internal/tasks/'+helper;w.programs={key:[]};peer=report(w)['peer']
  w.switch(wp);assert w.fn('api/task/cancel',{'task':1})[1];complete(w,10)
  assert report(w)['state']=='failed' and report(w)['physical_cleanup_pending']==1,report(w)
  assert w.data['railway:authority']['networks'] and not w.data['railway:tasks']['fleet_pool']['ready']
  net=next(iter(w.data['railway:authority']['networks'].values()))
  assert any(o['owner']==peer for o in net['resources'].values())
  w.programs.pop(key);w.switch(wp);assert w.fn('api/task/cleanup',{'task':1})[1],(helper,report(w),w.data['railway:api'])
  assert not w.data['railway:authority'].get('networks',{}) and w.data['railway:tasks']['fleet_pool']['ready']==1
  assert wc[-1]['Items'][0]['count']==13
 print('PASS rejected parking, peer-safety and ownership-proof helpers retain leases; restoring helpers permits explicit cargo-safe cleanup.',flush=True)

if __name__=='__main__':main()
