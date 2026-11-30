"""Minecraft integer-coordinate centering, selected-path placement and legacy fleet recovery."""
import copy,math
from pathlib import Path
from test_backend import compiled_fixture,world
from test_fleet import tick_all,report
from test_physical import clone_world
from command_vm import FN

def legacy_failed(base):
 b=copy.deepcopy(base);b.data['railway:authority']['next_id']=6
 v,m,p,c=world(b,20,suite='fleet',train=9,task_next=7)
 v.data['railway:tasks']['tasks']['t8']['report']['suite']=20
 # Recreate the shipped defect, not a bespoke failure result. Numeric macros become
 # integers; Minecraft centers X/Z. Freeze repeats the same half-block displacement.
 v.programs['internal/physical/deploy_position']=['$execute positioned $(x) $(y) $(z) run return run function railway:internal/physical/deploy_commit with storage railway:deploy ctx']
 lines=(FN/'internal/physical/freeze_prepare.mcfunction').read_text().splitlines()
 v.programs['internal/physical/freeze_prepare']=[x.replace('positioned 0.0 0.0 0.0 positioned ~$(x) ~$(y) ~$(z)','positioned $(x) $(y) $(z)') for x in lines]
 tick_all(v)
 r=report(v,8);assert r['state']=='failed' and r['checks_passed']==2 and r['stage']==32 and r['physical_cleanup_pending']==1,r
 aligned=[e['Pos'].copy() for e in c]
 for _ in range(3):tick_all(v)
 assert all(math.isclose(e['Pos'][0]-old[0],.5) and math.isclose(e['Pos'][2]-old[2],.5) for e,old in zip(c,aligned)),[e['Pos'] for e in c]
 assert r['train']==9 and r['peer']==10 and r['network']==7 and r['task']==8
 v.programs={};v.data['railway:dev']={'fixture':{'origin':m['Pos'].copy()}}
 return v,m,p,c

def main():
 # A parser behavior check independent of datapack implementation details.
 from world_vm import WorldVM
 assert WorldVM.coordinates(['10','64','-3'],[0,0,0])==[10.5,64.,-2.5]
 assert WorldVM.coordinates(['10.0','64.0','-3.0'],[0,0,0])==[10.,64.,-3.]
 assert WorldVM.coordinates(['~10','~64','~-3'],[0,0,0])==[10.,64.,-3.]
 base=compiled_fixture();length=base.data['railway:geometry']['paths']['p1']['metadata']['fine_length']
 assert base.score['#base_fine','rw.sys']!=length
 for section in range(8):
  origin=[-123.0,64.,477.] if section%2==0 else [241.375,65.0625,-188.75]
  head=((section+4)%8)*length//8+length//16
  v,m,p,c=world(base,20,suite='fleet',origin=origin,progress=head);tick_all(v)
  assert report(v)['stage']==33,report(v)
  peer=next(e for e in v.entities if 'railway.controller' in e.get('Tags',[]) and e['_scores']['rw.train']!=1)
  assert peer['Pos']==origin and peer['_scores']['rw.pos']==section*length//8+length//16,(section,peer['Pos'],peer['_scores']['rw.pos'])
  v.switch(p);assert v.fn('api/task/cancel',{'task':1})[1];tick_all(v)
  assert report(v)['state']=='cancelled' and peer['Pos']==[origin[0],origin[1]+20,origin[2]],report(v)
  assert c[-1]['Items'][0]['count']==13
 print('PASS all eight sections at negative/integer/fractional origins, exact parking and a selected route longer than the base loop.',flush=True)
 v,m,p,c=legacy_failed(base);print('PASS exact suite-20 screenshot reproduction: task 8, trains 9/10, network 7, two checks, stage 32, retained ownership and off-track carts.',flush=True)
 for e in v.data['railway:state']['trains'].values():e.pop('last_fault',None)
 before=len([x for x in v.messages if 'Physical authority held' in x])
 for _ in range(8):tick_all(v)
 after=len([x for x in v.messages if 'Physical authority held' in x]);assert after-before<=2
 print('PASS persistent origin fault reports at most once per train despite repeated held ticks.',flush=True)
 for damage in ('primary_member','peer_member','foreign_origin','unowned_destination','missing_journal'):
  w,wm,wp,allc=clone_world(v);wc=[e for e in allc if e['_scores']['rw.train']==9];pc=[e for e in allc if e['_scores']['rw.train']==10]
  if damage=='primary_member':w.entities.remove(wc[0])
  if damage=='peer_member':w.entities.remove(pc[0])
  if damage=='foreign_origin':w.data['railway:dev']['fixture']['origin'][0]+=10
  if damage=='unowned_destination':
   next(o for o in w.data['railway:authority']['networks']['n7']['resources'].values() if o['owner']==10 and o['occupied']==0)['owner']=0
   # Remove the whole admission, guaranteeing that the planned body is not owned.
   for o in w.data['railway:authority']['networks']['n7']['resources'].values():
    if o['owner']==10:o['owner']=0
  if damage=='missing_journal':w.data['railway:state']['trains']['t10'].pop('deployment')
  positions=[e['Pos'].copy() for e in w.entities];net=copy.deepcopy(w.data['railway:authority']['networks']['n7']);uids=[e['UUID'].copy() for e in w.entities]
  w.switch(wp);assert not w.fn('api/test/retry',{'task':8})[1],damage
  assert w.data['railway:api']['result']['ok']==0 and 'active' not in w.data['railway:tasks']
  assert [e['Pos'] for e in w.entities]==positions and [e['UUID'] for e in w.entities]==uids
  assert w.data['railway:authority']['networks']['n7']==net,damage
 print('PASS retry refuses missing original members, changed fixture origin, unowned destination and missing journal without relocation, spawns or lease release.',flush=True)
 uids=[e['UUID'].copy() for e in v.entities];next_train=v.data['railway:state']['next_train'];v.switch(p)
 assert v.fn('api/test/retry',{'task':8})[1],v.data['railway:api']
 assert report(v,8)['placement_repaired']==1 and report(v,8)['cleanup_completed']==1
 assert [e['UUID'] for e in v.entities]==uids and c[-1]['Items'][0]['count']==13
 assert v.data['railway:api']['result']['task']==9 and 'n7' not in v.data['railway:authority']['networks']
 for elapsed in range(3500):
  tick_all(v)
  if 'active' not in v.data['railway:tasks']:break
 else:raise AssertionError(report(v,9))
 assert report(v,9)['state']=='passed' and report(v,9)['suite']==21 and report(v,9)['checks_passed']==12 and report(v,9)['reloads_verified']==1,report(v,9)
 assert [e['UUID'] for e in v.entities]==uids and v.data['railway:state']['next_train']==next_train
 assert c[-1]['Items'][0]['count']==13 and not v.data['railway:authority']['networks']
 print('PASS one-command task-8 repair and retry completes all 12 fleet checks plus reload using exactly the original trains 9/10, UUIDs and cargo.',flush=True)

if __name__=='__main__':main()
