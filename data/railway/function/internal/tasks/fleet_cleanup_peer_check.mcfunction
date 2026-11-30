$execute unless data storage railway:state trains.t$(id).controller run return 0
execute unless data entity @s UUID run return 0
$execute unless data storage railway:state trains.t$(id){test_pool:1b,test_task:$(task)} run return 0
$data modify storage railway:fleet_work expected_uuid set from storage railway:state trains.t$(id).controller
execute store success score #ft_changed rw.sys run data modify storage railway:fleet_work expected_uuid set from entity @s UUID
execute unless score #ft_changed rw.sys matches 0 run return 0
$data modify storage railway:scratch ctx set value {id:$(id)}
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 run return 0
execute unless score #expected rw.sys matches 20 run return 0
$execute unless data storage railway:tasks tasks.t$(task).fleet.membership run return 0
$data modify storage railway:fleet_work expected_members set from storage railway:tasks tasks.t$(task).fleet.membership
$execute store success score #ft_changed rw.sys run data modify storage railway:fleet_work expected_members set from storage railway:state trains.t$(id).carts
execute unless score #ft_changed rw.sys matches 0 run return 0
scoreboard players set #ft_empty rw.sys 1
scoreboard players set #ft_empty_count rw.sys 0
$execute as @e[tag=railway.cart,scores={rw.train=$(id)}] run function railway:internal/tasks/fleet_empty_cart with storage railway:fleet_work peer_cleanup
execute unless score #ft_empty rw.sys matches 1 run return 0
execute unless score #ft_empty_count rw.sys matches 20 run return 0
$execute if entity @s[tag=railway.active] unless score @s rw.auth matches $(network) run return 0
$data modify storage railway:physical_test cleanup set value {task:$(task),id:$(id),network:$(network)}
execute if entity @s[tag=railway.active] store result score #ft_peer_pose rw.sys run function railway:internal/tasks/physical_cleanup_check with storage railway:physical_test cleanup
execute if entity @s[tag=railway.active] unless score #ft_peer_pose rw.sys matches 1 run return 0
return 1
