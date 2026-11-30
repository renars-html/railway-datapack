"""Regression for rejected macro functions and fail-closed cart identity checks.
This covers known-invalid indexed compound filters, not the full Minecraft parser.
"""
from pathlib import Path
from test_backend import compiled_fixture,world,run,report,tick
from world_vm import WorldVM
from command_vm import FN

def main():
 # Keep the exact invalid syntax that previously stalled case 22 as a negative fixture.
 v=WorldVM();v.programs={'broken':['scoreboard players set #executed rw.sys 1',
  '$execute unless data storage railway:authority networks.n$(network).extensions[0]{train:1,plan:6} run return 0']}
 assert not v.fn('broken',{'network':1})[1]
 assert ('#executed','rw.sys') not in v.score and v.parse_errors
 for p in FN.rglob('*.mcfunction'):
  assert ']{' not in p.read_text(),f'Unsupported indexed compound filter: {p}'
 print('PASS whole-function rejection before any command executes; runtime syntax scan clean.',flush=True)
 base=compiled_fixture()
 for broken in ('invalid_path','empty_body'):
  v,m,p,c=world(base,20,suite='authority')
  run(v,m,limit=200,until=lambda v:len(report(v)['checks'])==22)
  assert report(v)['state']=='running'
  name='internal/tasks/authority_cases/c22'
  v.programs[name]=['scoreboard players set #at_entered rw.sys 1',
   '$execute unless data storage railway:authority networks.n$(network).extensions[0]{train:1,plan:6} run return 0'] if broken=='invalid_path' else []
  before=report(v)['ticks'];tick(v,m)
  assert report(v)['state']=='failed',report(v)
  assert report(v)['authority_case']==22 and report(v)['ticks']==before+1
  assert 'did not start' in report(v)['error']
  assert report(v)['checks_passed']==22 and not v.data['railway:authority']['networks']
  assert c[-1]['Items'][0]['count']==13 and v.score['@s','rw.vel']==0
 print('PASS original 22-check stall reproduced and reported in one tick, with cargo-preserving cleanup.',flush=True)
 for damage in ('none','wrong_uuid','wrong_slot','missing_slot','missing_uuid','missing_entity_uuid','broken_helper'):
  v,m,p,c=world(base,20,suite='authority');v.switch(m);v.score['#tick','rw.sys']=40
  member=v.data['railway:state']['trains']['t1']['carts'][3]
  if damage=='wrong_uuid':member['uuid']=[900,0,0,1]
  if damage=='wrong_slot':member['index']=4
  if damage=='missing_slot':member.pop('index')
  if damage=='missing_uuid':member.pop('uuid')
  if damage=='missing_entity_uuid':c[3].pop('UUID')
  if damage=='broken_helper':v.programs['internal/movement/validate_uuid']=[]
  v.data['railway:scratch']['ctx']={'id':1}
  result=v.fn('internal/movement/validate',{'id':1})[1]
  assert result==(damage=='none'),damage
  if damage!='none':assert c[3]['_scores']['rw.validtick']==-1,damage
  if damage=='broken_helper':
   v.switch(c[0]);old=c[0]['Pos'].copy()
   assert not v.fn('internal/composition/park')[1]
   assert c[0]['Pos']==old and 'railway.cart' in c[0]['Tags']
 print('PASS valid identity, wrong/missing UUID/slot and rejected validation/parking helpers.',flush=True)
 for count in (1,20,64):
  v,m,p,c=world(base,count,suite='authority');run(v,m,limit=200)
  assert report(v)['state']=='passed' and report(v)['checks_passed']==26,report(v)
  assert report(v)['suite']==17 and v.reloads==2
 print('PASS fixed focused suite 17 with 1/20/64 carts, two reloads and all 26 checks.',flush=True)

if __name__=='__main__':main()
