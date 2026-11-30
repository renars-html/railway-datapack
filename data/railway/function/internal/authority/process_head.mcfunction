execute if data storage railway:authority_work head{kind:"extend"} run return run function railway:internal/authority/process_extension with storage railway:authority_work head
scoreboard players set #au_mode rw.sys 0
execute store result score #au_known rw.sys run function railway:internal/authority/client_known with storage railway:authority_work head
execute unless score #au_known rw.sys matches 1 run return run function railway:internal/authority/invalid_client with storage railway:authority_work head
# A cancelled/replaced ticket is stale; it must not grant a new request accidentally.
$execute unless data storage railway:authority networks.n$(network).clients.c$(train){plan:$(plan),ticket:$(ticket)} run return run function railway:internal/authority/pop with storage railway:authority_work head
$execute unless data storage railway:authority networks.n$(network).clients.c$(train){state:"queued"} unless data storage railway:authority networks.n$(network).clients.c$(train){state:"granting"} run return run function railway:internal/authority/pop with storage railway:authority_work head
$execute unless data storage railway:authority networks.n$(network).plans.p$(plan) run return 0
scoreboard players set #au_replay rw.sys 0
$execute if data storage railway:authority networks.n$(network).clients.c$(train){state:"granting"} run scoreboard players set #au_replay rw.sys 1
$data modify storage railway:authority_work requirements set from storage railway:authority networks.n$(network).plans.p$(plan).requirements
$data modify storage railway:authority_work scan set value {network:$(network),train:$(train)}
scoreboard players set #au_i rw.sys 0
scoreboard players set #au_valid rw.sys 1
execute store result score #au_count rw.sys run data get storage railway:authority_work requirements
function railway:internal/authority/check_available
execute unless score #au_valid rw.sys matches 1 run return 0
# Journal the selected client before committing; replay accepts its already-owned resources.
$data modify storage railway:authority networks.n$(network).clients.c$(train).state set value "granting"
scoreboard players set #au_i rw.sys 0
function railway:internal/authority/commit
$data modify storage railway:authority networks.n$(network).clients.c$(train).state set value "granted"
$data remove storage railway:authority networks.n$(network).clients.c$(train).blocked_resource
return run function railway:internal/authority/pop with storage railway:authority_work head
