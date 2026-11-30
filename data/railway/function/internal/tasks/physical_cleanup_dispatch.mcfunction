scoreboard players set #pt_clean rw.sys 0
scoreboard players set #task_action rw.sys 1
scoreboard players set #api_silent rw.sys 1
$execute in minecraft:overworld as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id),rw.run=0,rw.vel=0}] at @s run function railway:internal/tasks/physical_cleanup_retry with storage railway:task_work ctx
scoreboard players set #task_action rw.sys 0
scoreboard players set #api_silent rw.sys 0
execute unless score #pt_clean rw.sys matches 1 run return 0
data modify storage railway:api result set value {ok:1b,cleanup_completed:1b}
return 1
