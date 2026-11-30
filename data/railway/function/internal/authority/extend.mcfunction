execute store result score #au_known rw.sys run function railway:internal/authority/client_known with storage railway:authority_work ctx
execute unless score #au_known rw.sys matches 1 run return 0
execute store result score #au_ready rw.sys run function railway:internal/authority/ready with storage railway:authority_work ctx
execute unless score #au_ready rw.sys matches 1 run return 0
$execute unless data storage railway:authority networks.n$(network).plans.p$(plan) run return 0
$execute unless data storage railway:authority networks.n$(network).clients.c$(train){state:"granted"} run return 0
$execute if data storage railway:authority networks.n$(network).clients.c$(train).pending{plan:$(plan),state:"queued"} run return run function railway:internal/authority/client_result with storage railway:authority_work ctx
$execute if data storage railway:authority networks.n$(network).clients.c$(train).pending run return 0
function railway:internal/authority/ensure_extensions with storage railway:authority_work ctx
# A locked junction may never be reconfigured, even if its owner requests the change.
$data modify storage railway:authority_work requirements set from storage railway:authority networks.n$(network).plans.p$(plan).requirements
$data modify storage railway:authority_work scan set value {network:$(network),train:$(train)}
scoreboard players set #au_i rw.sys 0
scoreboard players set #au_valid rw.sys 1
scoreboard players set #au_complete rw.sys 1
execute store result score #au_count rw.sys run data get storage railway:authority_work requirements
function railway:internal/authority/check_extension_settings
execute unless score #au_valid rw.sys matches 1 run return 0
$execute if score #au_complete rw.sys matches 1 if data storage railway:authority networks.n$(network).clients.c$(train){plan:$(plan)} run return run function railway:internal/authority/client_result with storage railway:authority_work ctx
$execute store result score #au_count rw.sys run data get storage railway:authority networks.n$(network).extensions
execute unless score #au_count rw.sys matches ..127 run return 0
$execute store result score #au_ticket rw.sys run data get storage railway:authority networks.n$(network).next_ticket
execute if score #au_ticket rw.sys matches 2147483646.. run return 0
scoreboard players add #au_ticket rw.sys 1
$execute store result storage railway:authority networks.n$(network).next_ticket int 1 run scoreboard players get #au_ticket rw.sys
$data modify storage railway:authority networks.n$(network).clients.c$(train).pending set value {state:"queued",plan:$(plan)}
$data modify storage railway:authority networks.n$(network).clients.c$(train).pending.previous_plan set from storage railway:authority networks.n$(network).clients.c$(train).plan
$execute store result storage railway:authority networks.n$(network).clients.c$(train).pending.ticket int 1 run scoreboard players get #au_ticket rw.sys
$data modify storage railway:authority_work queued set value {kind:"extend",train:$(train),plan:$(plan)}
execute store result storage railway:authority_work queued.ticket int 1 run scoreboard players get #au_ticket rw.sys
$data modify storage railway:authority networks.n$(network).extensions append from storage railway:authority_work queued
return run function railway:internal/authority/client_result with storage railway:authority_work ctx
