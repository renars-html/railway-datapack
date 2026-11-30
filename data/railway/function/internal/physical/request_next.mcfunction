$execute store result score #pa_active rw.sys run data get storage railway:authority networks.n$(network).clients.c$(train).plan
$data modify storage railway:authority_work ctx set value {network:$(network),train:$(train)}
# A delayed queued request may be superseded safely; a committing one never is.
$execute if data storage railway:authority networks.n$(network).clients.c$(train).pending store result score #pa_pending rw.sys run data get storage railway:authority networks.n$(network).clients.c$(train).pending.plan
$execute if data storage railway:authority networks.n$(network).clients.c$(train).pending unless score #pa_pending rw.sys = #pa_desired rw.sys run function railway:internal/authority/cancel_extension with storage railway:authority_work ctx
$execute if data storage railway:authority networks.n$(network).clients.c$(train).pending run return 1
execute if score #pa_active rw.sys = #pa_desired rw.sys run return 1
execute store result storage railway:authority_work ctx.plan int 1 run scoreboard players get #pa_desired rw.sys
function railway:internal/authority/extend with storage railway:authority_work ctx
