execute store result score #au_known rw.sys run function railway:internal/authority/client_known with storage railway:authority_work ctx
execute unless score #au_known rw.sys matches 1 run return 0
$execute unless data storage railway:authority networks.n$(network){state:"ready"} run return 0
$execute store result score #au_profile rw.sys run data get storage railway:authority networks.n$(network).profile
execute unless score #au_profile rw.sys = #base_profile rw.sys run return 0
$execute unless data storage railway:authority networks.n$(network).plans.p$(plan) run return 0
$execute unless data storage railway:authority networks.n$(network).clients.c$(train) run return 0
$execute if data storage railway:authority networks.n$(network).clients.c$(train){plan:$(plan),state:"queued"} run return run function railway:internal/authority/client_result with storage railway:authority_work ctx
$execute if data storage railway:authority networks.n$(network).clients.c$(train){plan:$(plan),state:"granted"} run return run function railway:internal/authority/client_result with storage railway:authority_work ctx
$execute unless data storage railway:authority networks.n$(network).clients.c$(train){state:"idle"} run return 0
$execute store result score #au_count rw.sys run data get storage railway:authority networks.n$(network).queue
execute unless score #au_count rw.sys matches ..31 run return 0
$execute store result score #au_ticket rw.sys run data get storage railway:authority networks.n$(network).next_ticket
execute if score #au_ticket rw.sys matches 2147483646.. run return 0
scoreboard players add #au_ticket rw.sys 1
$execute store result storage railway:authority networks.n$(network).next_ticket int 1 run scoreboard players get #au_ticket rw.sys
$data modify storage railway:authority networks.n$(network).clients.c$(train).plan set value $(plan)
$data modify storage railway:authority networks.n$(network).clients.c$(train).state set value "queued"
$execute store result storage railway:authority networks.n$(network).clients.c$(train).ticket int 1 run scoreboard players get #au_ticket rw.sys
$data modify storage railway:authority_work queued set value {train:$(train),plan:$(plan)}
execute store result storage railway:authority_work queued.ticket int 1 run scoreboard players get #au_ticket rw.sys
$data modify storage railway:authority networks.n$(network).queue append from storage railway:authority_work queued
return run function railway:internal/authority/client_result with storage railway:authority_work ctx
