scoreboard players set #ft_peers rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] run scoreboard players add #ft_peers rw.sys 1
execute unless score #ft_peers rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$execute if entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id),rw.recover=1}] run return 1
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] at @s store result score #ft_ok rw.sys run function railway:internal/tasks/fleet_check_controller with storage railway:fleet_work monitor
execute unless score #ft_ok rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$execute unless data storage railway:tasks tasks.t$(task).fleet.membership run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:fleet_work peer_members set from storage railway:tasks tasks.t$(task).fleet.membership
$execute store success score #ft_changed rw.sys run data modify storage railway:fleet_work peer_members set from storage railway:state trains.t$(id).carts
execute unless score #ft_changed rw.sys matches 0 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] at @s run function railway:internal/tasks/fleet_peer_pose with storage railway:fleet_work monitor
$execute store result score #ft_distance rw.sys run data get storage railway:tasks tasks.t$(task).fleet.peer_distance
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] run scoreboard players operation #ft_distance rw.sys += @s rw.vel
$execute store result storage railway:tasks tasks.t$(task).fleet.peer_distance int 1 run scoreboard players get #ft_distance rw.sys
$execute store result score #ft_distance rw.sys run data get storage railway:tasks tasks.t$(task).fleet.primary_distance
scoreboard players operation #ft_distance rw.sys += @s rw.vel
$execute store result storage railway:tasks tasks.t$(task).fleet.primary_distance int 1 run scoreboard players get #ft_distance rw.sys
