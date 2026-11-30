# Stop both before any cleanup proof. Keep all leases until the entire pair is proved.
$data modify storage railway:scratch ctx set value {id:$(peer)}
function railway:internal/movement/control_emergency_stop with storage railway:scratch ctx
$data modify storage railway:scratch ctx set value {id:$(id)}
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
$data modify storage railway:physical_test cleanup set value {task:$(task),id:$(id),network:$(network)}
execute store result score #ft_primary_clean rw.sys run function railway:internal/tasks/physical_cleanup_check with storage railway:physical_test cleanup
execute unless score #ft_primary_clean rw.sys matches 1 run return 0
scoreboard players set #ft_other rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.active] unless score @s rw.train matches $(id) unless score @s rw.train matches $(peer) run scoreboard players set #ft_other rw.sys 1
execute unless score #ft_other rw.sys matches 0 run return 0
$data modify storage railway:fleet_work peer_cleanup set value {task:$(task),id:$(peer),network:$(network)}
scoreboard players set #ft_peer_controllers rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(peer)}] run scoreboard players add #ft_peer_controllers rw.sys 1
execute unless score #ft_peer_controllers rw.sys matches 1 run return 0
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(peer)}] at @s store result score #ft_peer_clean rw.sys run function railway:internal/tasks/fleet_cleanup_peer_check with storage railway:fleet_work peer_cleanup
execute unless score #ft_peer_clean rw.sys matches 1 run return 0
# All identity, membership, origin and pose proofs precede relocation/removal of the peer.
$execute store result storage railway:fleet_work peer_cleanup.x double 1 run data get storage railway:authority networks.n$(network).origin[0]
$execute store result storage railway:fleet_work peer_cleanup.y double 1 run data get storage railway:authority networks.n$(network).origin[1]
$execute store result storage railway:fleet_work peer_cleanup.z double 1 run data get storage railway:authority networks.n$(network).origin[2]
scoreboard players set #ft_parked rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(peer)}] run function railway:internal/tasks/fleet_park_at with storage railway:fleet_work peer_cleanup
execute unless score #ft_parked rw.sys matches 20 run return 0
$data modify storage railway:scratch ctx set value {id:$(id)}
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
$data modify storage railway:physical_test cleanup set value {task:$(task),id:$(id),network:$(network)}
execute store result score #ft_primary_clean rw.sys run function railway:internal/tasks/physical_cleanup_controller with storage railway:physical_test cleanup
execute unless score #ft_primary_clean rw.sys matches 1 run return 0
data modify storage railway:tasks fleet_pool.ready set value 1b
$data remove storage railway:tasks tasks.t$(task).report.physical_cleanup_pending
return 1
