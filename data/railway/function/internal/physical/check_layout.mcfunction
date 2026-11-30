execute store result score #pa_identity rw.sys run function railway:internal/physical/controller_identity with storage railway:physical_work ctx
execute unless score #pa_identity rw.sys matches 1 run return 0
$execute unless data storage railway:authority networks.n$(network){state:"ready"} run return 0
$execute unless data storage railway:authority networks.n$(network).layout{margin:8000} run return 0
scoreboard players set #pa_layout_version rw.sys 0
$execute store result score #pa_layout_version rw.sys run data get storage railway:authority networks.n$(network).layout.version
execute unless score #pa_layout_version rw.sys matches 1..2 run return 0
$execute store result score #pa_margin rw.sys run data get storage railway:authority networks.n$(network).layout.margin
$execute store result score #pa_offset rw.sys run data get storage railway:authority networks.n$(network).layout.offset
execute unless score #pa_offset rw.sys = #offset rw.dev run return 0
$execute store result score #pa_net_profile rw.sys run data get storage railway:authority networks.n$(network).profile
execute unless score #pa_net_profile rw.sys = #base_profile rw.sys run return 0
execute unless score @s rw.count matches 1..64 run return 0
execute unless score @s rw.count = #expected rw.sys run return 0
$execute store result score #pa_geo rw.sys run data get storage railway:authority networks.n$(network).layout.path
$execute store result score #pa_profile rw.sys run data get storage railway:authority networks.n$(network).layout.profile
execute unless score @s rw.geom = #pa_geo rw.sys run return 0
execute unless score #pa_profile rw.sys = #base_profile rw.sys run return 0
$execute store result score #pa_count rw.sys run data get storage railway:authority networks.n$(network).layout.count_cap
$execute store result score #pa_speed rw.sys run data get storage railway:authority networks.n$(network).layout.cruise_cap
$execute store result score #pa_brake rw.sys run data get storage railway:authority networks.n$(network).layout.brake_min
$execute store result score #pa_length rw.sys run data get storage railway:authority networks.n$(network).layout.length
execute unless score @s rw.pos matches 0.. run return 0
execute if score @s rw.pos >= #pa_length rw.sys run return 0
execute if score @s rw.count > #pa_count rw.sys run return 0
execute if score @s rw.cruise > #pa_speed rw.sys run return 0
execute if score @s rw.brake < #pa_brake rw.sys run return 0
$execute if data storage railway:authority networks.n$(network).origin run data modify storage railway:physical_work origin set from storage railway:authority networks.n$(network).origin
$execute if data storage railway:authority networks.n$(network).origin store success score #pa_moved rw.sys run data modify storage railway:physical_work origin set from entity @s Pos
$execute if data storage railway:authority networks.n$(network).origin unless score #pa_moved rw.sys matches 0 run return 0
return run function railway:internal/physical/group with storage railway:physical_work ctx
