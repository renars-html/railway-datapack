$execute unless data storage railway:authority networks.n$(network){kind:"test",task:$(task),state:"ready"} run return 0
$execute unless data storage railway:authority networks.n$(network).layout{version:2,path:$(path),margin:8000} run return 0
$execute unless data storage railway:state trains.t$(peer){test_pool:1b,test_task:$(task)} run return 0
$execute unless data storage railway:state trains.t$(peer).deployment{network:$(network),state:"placing"} run return 0
$execute unless data storage railway:tasks fleet_pool{train:$(peer),ready:0b,count:20} run return 0
$execute unless data storage railway:geometry paths.p$(path){state:"ready"} run return 0
$execute store result score #repair_profile rw.sys run data get storage railway:authority networks.n$(network).profile
execute unless score #repair_profile rw.sys = #base_profile rw.sys run return 0
$execute store result score #repair_profile rw.sys run data get storage railway:geometry paths.p$(path).metadata.profile
execute unless score #repair_profile rw.sys = #base_profile rw.sys run return 0
$execute store result score #repair_offset rw.sys run data get storage railway:authority networks.n$(network).layout.offset
execute unless score #repair_offset rw.sys = #offset rw.dev run return 0
# Recorded deployment origin must still be the current fixture origin.
execute unless data storage railway:dev fixture.origin run return 0
$data modify storage railway:repair_work origin set from storage railway:authority networks.n$(network).origin
execute store success score #repair_changed rw.sys run data modify storage railway:repair_work origin set from storage railway:dev fixture.origin
execute unless score #repair_changed rw.sys matches 0 run return 0
$execute store result score #pa_length rw.sys run data get storage railway:authority networks.n$(network).layout.length
$execute store result score #repair_length rw.sys run data get storage railway:geometry paths.p$(path).metadata.fine_length
execute unless score #repair_length rw.sys = #pa_length rw.sys run return 0
scoreboard players set #pa_margin rw.sys 8000
scoreboard players set #repair_other rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.active] unless score @s rw.train matches $(id) unless score @s rw.train matches $(peer) run scoreboard players set #repair_other rw.sys 1
execute unless score #repair_other rw.sys matches 0 run return 0
data modify storage railway:api result.repair_stage set value "identity_and_owned_destinations"
$data modify storage railway:repair_work primary set value {task:$(task),id:$(id),network:$(network),path:$(path),peer:0}
$data modify storage railway:repair_work peer set value {task:$(task),id:$(peer),network:$(network),path:$(path),peer:1}
$execute store result storage railway:repair_work primary.count int 1 run data get storage railway:tasks tasks.t$(task).report.primary_carts
data modify storage railway:repair_work peer.count set value 20
scoreboard players set #repair_controllers rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(id)}] run scoreboard players add #repair_controllers rw.sys 1
execute unless score #repair_controllers rw.sys matches 1 run return 0
scoreboard players set #repair_controllers rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(peer)}] run scoreboard players add #repair_controllers rw.sys 1
execute unless score #repair_controllers rw.sys matches 1 run return 0
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(id)}] store result score #repair_primary rw.sys run function railway:internal/tasks/repair_prove with storage railway:repair_work primary
execute unless score #repair_primary rw.sys matches 1 run return 0
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(peer)}] store result score #repair_peer rw.sys run function railway:internal/tasks/repair_prove with storage railway:repair_work peer
execute unless score #repair_peer rw.sys matches 1 run return 0
# Both complete destinations are already owned. Only now may any entity move.
data modify storage railway:api result.repair_stage set value "relocating_original_members"
$data modify storage railway:repair_work primary.x set from storage railway:authority networks.n$(network).origin[0]
$data modify storage railway:repair_work primary.y set from storage railway:authority networks.n$(network).origin[1]
$data modify storage railway:repair_work primary.z set from storage railway:authority networks.n$(network).origin[2]
data modify storage railway:repair_work peer.x set from storage railway:repair_work primary.x
data modify storage railway:repair_work peer.y set from storage railway:repair_work primary.y
data modify storage railway:repair_work peer.z set from storage railway:repair_work primary.z
data modify storage railway:repair_work probe_place set from storage railway:repair_work primary
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(id)}] store result score #repair_primary rw.sys run function railway:internal/tasks/repair_position with storage railway:repair_work primary
execute unless score #repair_primary rw.sys matches 1 run return 0
data modify storage railway:repair_work probe_place set from storage railway:repair_work peer
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(peer)}] store result score #repair_peer rw.sys run function railway:internal/tasks/repair_position with storage railway:repair_work peer
execute unless score #repair_peer rw.sys matches 1 run return 0
return 1
