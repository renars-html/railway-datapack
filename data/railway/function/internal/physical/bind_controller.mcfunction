execute store result score #pa_base_ready rw.sys run function railway:internal/recovery/controller_ready with storage railway:scratch ctx
execute unless score #pa_base_ready rw.sys matches 1 run return 0
execute store result score #pa_pose rw.sys run function railway:internal/physical/validate_pose
execute unless score #pa_pose rw.sys matches 1 run return 0
$data modify storage railway:physical_work ctx set value {network:$(network),train:$(id)}
execute store result score #pa_ready rw.sys run function railway:internal/physical/check_layout with storage railway:physical_work ctx
execute unless score #pa_ready rw.sys matches 1 run return 0
$execute unless data storage railway:authority networks.n$(network).origin run data modify storage railway:authority networks.n$(network).origin set from entity @s Pos
function railway:internal/physical/select_plan
function railway:internal/physical/read_admission with storage railway:physical_work ctx
$data modify storage railway:authority_work ctx set value {network:$(network),train:$(id)}
function railway:internal/authority/register_client with storage railway:authority_work ctx
$execute unless data storage railway:authority networks.n$(network).clients.c$(id){state:"idle"} run return 0
execute store result storage railway:authority_work ctx.plan int 1 run scoreboard players get #pa_desired rw.sys
execute store result score #pa_action rw.sys run function railway:internal/authority/request with storage railway:authority_work ctx
execute unless score #pa_action rw.sys matches 1 run return 0
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$execute unless data storage railway:authority networks.n$(network).clients.c$(id){state:"granted"} run return run function railway:internal/physical/bind_denied with storage railway:physical_work ctx
$scoreboard players set @s rw.auth $(network)
scoreboard players operation @s rw.authpos = @s rw.pos
scoreboard players set @s rw.authhalt 0
scoreboard players set @s rw.authdirty 0
scoreboard players set @s rw.authwait 0
execute if score @s rw.traffic matches 1 run function railway:internal/traffic/disable_controller
function railway:internal/physical/update
execute unless score #pa_ready rw.sys matches 1 run return 0
return 1
