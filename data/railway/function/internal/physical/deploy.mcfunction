$data modify storage railway:deploy status set value {train:$(id),network:$(network),section:$(section),step:"validation"}
$execute unless data storage railway:deploy raw{train:$(id),network:$(network),section:$(section)} run return 0
$data modify storage railway:scratch ctx set value {id:$(id)}
$execute unless data storage railway:state trains.t$(id) run return 0
$execute if data storage railway:state trains.t$(id){state:"retired"} run return 0
$execute if data storage railway:state trains.t$(id).service_route run return 0
$execute if entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] run return 0
$execute unless data storage railway:authority networks.n$(network){state:"ready"} run return 0
$execute unless data storage railway:authority networks.n$(network).layout{version:2,margin:8000} run return 0
$execute unless data storage railway:authority networks.n$(network).origin run return 0
$execute store result score #dp_profile rw.sys run data get storage railway:authority networks.n$(network).profile
execute unless score #dp_profile rw.sys = #base_profile rw.sys run return 0
$execute store result score #dp_geometry rw.sys run data get storage railway:authority networks.n$(network).layout.path
execute store result storage railway:deploy ctx.path int 1 run scoreboard players get #dp_geometry rw.sys
execute store result score #dp_geo_ok rw.sys run function railway:internal/physical/deploy_geometry with storage railway:deploy ctx
execute unless score #dp_geo_ok rw.sys matches 1 run return 0
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 run return 0
$execute store result score #dp_cap rw.sys run data get storage railway:authority networks.n$(network).layout.count_cap
execute unless score #expected rw.sys matches 1..64 run return 0
execute if score #expected rw.sys > #dp_cap rw.sys run return 0
$execute store result score #dp_offset rw.sys run data get storage railway:authority networks.n$(network).layout.offset
execute unless score #dp_offset rw.sys = #offset rw.dev run return 0
$execute store result score #dp_length rw.sys run data get storage railway:authority networks.n$(network).layout.length
$execute store result score #dp_window rw.sys run data get storage railway:authority networks.n$(network).layout.window_size
# The first two-controller adapter requires disjoint half-loop admission windows.
execute unless score #dp_window rw.sys matches 1..4 run return 0
scoreboard players set #dp_controllers rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(id)}] run scoreboard players add #dp_controllers rw.sys 1
execute unless score #dp_controllers rw.sys matches 1 run return 0
scoreboard players set #dp_group rw.sys 0
scoreboard players set #dp_bad rw.sys 0
execute as @e[type=minecraft:marker,tag=railway.active] run function railway:internal/physical/deploy_peer with storage railway:deploy ctx
execute unless score #dp_group rw.sys matches 1 run return 0
execute unless score #dp_bad rw.sys matches 0 run return 0
scoreboard players set #dp_riders rw.sys 0
$execute as @e[tag=railway.cart,scores={rw.train=$(id)}] on passengers run scoreboard players set #dp_riders rw.sys 1
execute unless score #dp_riders rw.sys matches 0 run return 0
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(id)}] store result score #dp_identity rw.sys run function railway:internal/physical/deploy_identity with storage railway:deploy ctx
execute unless score #dp_identity rw.sys matches 1 run return 0
data modify storage railway:deploy status.step set value "admission"
$data modify storage railway:authority_work ctx set value {network:$(network),train:$(id)}
function railway:internal/authority/register_client with storage railway:authority_work ctx
$execute unless data storage railway:authority networks.n$(network).clients.c$(id){state:"idle"} run return 0
$execute store result storage railway:authority_work ctx.plan int 1 run data get storage railway:authority networks.n$(network).layout.intervals[$(section)].plan
execute store result score #dp_grant rw.sys run function railway:internal/authority/request with storage railway:authority_work ctx
execute unless score #dp_grant rw.sys matches 1 run return 0
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$execute unless data storage railway:authority networks.n$(network).clients.c$(id){state:"granted"} run return run function railway:internal/physical/deploy_denied with storage railway:deploy ctx
data modify storage railway:deploy status.step set value "placement"
# Journal before any entity relocation. Failure retains the claimed resources.
$data modify storage railway:state trains.t$(id).deployment set value {network:$(network),section:$(section),state:"placing"}
$data modify storage railway:deploy ctx.x set from storage railway:authority networks.n$(network).origin[0]
$data modify storage railway:deploy ctx.y set from storage railway:authority networks.n$(network).origin[1]
$data modify storage railway:deploy ctx.z set from storage railway:authority networks.n$(network).origin[2]
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(id)}] store result score #dp_done rw.sys run function railway:internal/physical/deploy_position with storage railway:deploy ctx
execute unless score #dp_done rw.sys matches 1 run return 0
data modify storage railway:deploy status.step set value "ready"
data modify storage railway:api result set value {ok:1b}
return 1
