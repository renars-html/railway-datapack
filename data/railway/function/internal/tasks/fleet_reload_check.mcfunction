scoreboard players set #ft_entered rw.sys 1
$execute if entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(peer),rw.recover=1}] run return 1
$execute store result score #ft_pos rw.sys run data get storage railway:tasks tasks.t$(task).fleet.primary_pos
execute unless score @s rw.pos = #ft_pos rw.sys run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
execute unless score @s rw.run matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
execute unless score @s rw.authwait matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$execute store result score #ft_pos rw.sys run data get storage railway:tasks tasks.t$(task).fleet.peer_pos
scoreboard players set #ft_peer_hold rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(peer),rw.vel=0,rw.run=0}] if score @s rw.pos = #ft_pos rw.sys run scoreboard players set #ft_peer_hold rw.sys 1
execute unless score #ft_peer_hold rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_reload_preserves_both_intents"
function railway:internal/tasks/reload_verified with storage railway:task_work ctx
$data modify storage railway:scratch ctx set value {id:$(peer)}
execute store result score #ft_ok rw.sys run function railway:internal/movement/control_start with storage railway:scratch ctx
execute unless score #ft_ok rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
