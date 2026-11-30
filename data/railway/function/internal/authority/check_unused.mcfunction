$execute unless data storage railway:authority networks.n$(network).plans.p$(plan) run return 0
$data modify storage railway:authority_work requirements set from storage railway:authority networks.n$(network).plans.p$(plan).requirements
$scoreboard players set #au_unused rw.sys $(resource)
scoreboard players set #au_i rw.sys 0
scoreboard players set #au_unused_valid rw.sys 1
execute store result score #au_count rw.sys run data get storage railway:authority_work requirements
function railway:internal/authority/unused_step
return run scoreboard players get #au_unused_valid rw.sys
