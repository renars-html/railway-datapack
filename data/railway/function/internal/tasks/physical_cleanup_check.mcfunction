$execute unless data storage railway:state trains.t$(id).controller run return 0
execute unless data entity @s UUID run return 0
$execute unless data storage railway:authority networks.n$(network){kind:"test",task:$(task)} run return 0
$scoreboard players set #pt_net rw.sys $(network)
execute if score @s rw.auth matches 1.. unless score @s rw.auth = #pt_net rw.sys run return 0
execute unless score #valid rw.sys matches 1 run scoreboard players set @s rw.authhalt 1
execute unless score #valid rw.sys matches 1 run return 0
$data modify storage railway:physical_test controller_uuid set from storage railway:state trains.t$(id).controller
execute store success score #pt_different rw.sys run data modify storage railway:physical_test controller_uuid set from entity @s UUID
execute unless score #pt_different rw.sys matches 0 run return 0
$execute if data storage railway:authority networks.n$(network).origin run data modify storage railway:physical_test origin_check set from storage railway:authority networks.n$(network).origin
$execute if data storage railway:authority networks.n$(network).origin store success score #pt_different rw.sys run data modify storage railway:physical_test origin_check set from entity @s Pos
$execute if data storage railway:authority networks.n$(network).origin unless score #pt_different rw.sys matches 0 run return 0
$execute if data storage railway:authority networks.n$(network).layout store result score #pt_geometry rw.sys run data get storage railway:authority networks.n$(network).layout.path
$execute if data storage railway:authority networks.n$(network).layout unless score @s rw.geom = #pt_geometry rw.sys run return 0
execute store result score #pt_pose rw.sys run function railway:internal/physical/validate_pose
execute unless score #pt_pose rw.sys matches 1 run return 0
return 1
