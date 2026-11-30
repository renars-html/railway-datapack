execute store result score #au_access rw.sys run function railway:internal/authority/access with storage railway:authority_work ctx
execute unless score #au_access rw.sys matches 1 run return 0
$execute unless data storage railway:authority_work plan_raw{network:$(network),plan:$(plan)} run return 0
$execute unless data storage railway:authority networks.n$(network){state:"draft"} run return 0
$execute if data storage railway:authority networks.n$(network).plans.p$(plan) run return 0
scoreboard players set #au_count rw.sys 0
execute store result score #au_count rw.sys run data get storage railway:authority_work plan_raw.requirements
execute unless score #au_count rw.sys matches 1..16 run return 0
$data modify storage railway:authority_work check set value {network:$(network)}
data modify storage railway:authority_work seen set value {}
scoreboard players set #au_i rw.sys 0
scoreboard players set #au_valid rw.sys 1
scoreboard players set #au_last_junction rw.sys 1
function railway:internal/authority/validate_requirements
execute unless score #au_valid rw.sys matches 1 run return 0
execute unless score #au_last_junction rw.sys matches 0 run return 0
$data modify storage railway:authority networks.n$(network).plans.p$(plan) set value {id:$(plan)}
$data modify storage railway:authority networks.n$(network).plans.p$(plan).requirements set from storage railway:authority_work plan_raw.requirements
$data modify storage railway:authority networks.n$(network).plan_ids append value $(plan)
data modify storage railway:api result set value {ok:1b}
return 1
