# Identity is checked before acting on a stale ticket.
$execute unless data storage railway:authority networks.n$(network).clients.c$(train).pending{plan:$(plan),ticket:$(ticket)} run return run function railway:internal/authority/pop with storage railway:authority_work head
execute store result score #au_known rw.sys run function railway:internal/authority/client_known with storage railway:authority_work head
execute unless score #au_known rw.sys matches 1 run return run function railway:internal/authority/invalid_client with storage railway:authority_work head
# Suspension retains both the authority and its handover ticket; no automatic release.
$execute if data storage railway:authority networks.n$(network).clients.c$(train){state:"suspended"} run return 0
$execute unless data storage railway:authority networks.n$(network).clients.c$(train){state:"granted"} run return 0
$execute unless data storage railway:authority networks.n$(network).plans.p$(plan) run return 0
$data modify storage railway:authority_work requirements set from storage railway:authority networks.n$(network).plans.p$(plan).requirements
$data modify storage railway:authority_work scan set value {network:$(network),train:$(train)}
scoreboard players set #au_mode rw.sys 1
scoreboard players set #au_replay rw.sys 0
scoreboard players set #au_i rw.sys 0
scoreboard players set #au_valid rw.sys 1
execute store result score #au_count rw.sys run data get storage railway:authority_work requirements
function railway:internal/authority/check_available
execute unless score #au_valid rw.sys matches 1 run return 0
$data modify storage railway:authority networks.n$(network).clients.c$(train).pending.state set value "granting"
scoreboard players set #au_i rw.sys 0
function railway:internal/authority/commit
# The old occupied footprint is retained even when it is absent from the new plan.
$data modify storage railway:authority networks.n$(network).clients.c$(train).last_extension set from storage railway:authority networks.n$(network).clients.c$(train).pending
$data modify storage railway:authority networks.n$(network).clients.c$(train).last_extension.state set value "granted"
$data modify storage railway:authority networks.n$(network).clients.c$(train).plan set value $(plan)
$data modify storage railway:authority networks.n$(network).clients.c$(train).ticket set value $(ticket)
$data remove storage railway:authority networks.n$(network).clients.c$(train).pending
$data remove storage railway:authority networks.n$(network).clients.c$(train).blocked_resource
return run function railway:internal/authority/pop with storage railway:authority_work head
