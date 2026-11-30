$execute unless entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id),rw.geom=1..,rw.route=1..,rw.signal=0,rw.override=0,rw.recover=0}] run return 0
scoreboard players set #tr_controllers rw.sys 0
execute as @e[type=minecraft:marker,tag=railway.active] run scoreboard players add #tr_controllers rw.sys 1
execute unless score #tr_controllers rw.sys matches 1 run return 0
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 run return 0
execute store result score #task_id rw.sys run data get storage railway:tasks next_id
execute if score #task_id rw.sys matches 2147483646.. run return 0
scoreboard players add #task_id rw.sys 1
execute store result storage railway:task_work ctx.task int 1 run scoreboard players get #task_id rw.sys
$data modify storage railway:task_work ctx.id set value $(id)
scoreboard players set #task_started rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] at @s store result score #task_started rw.sys run function railway:internal/tasks/start_controller with storage railway:task_work ctx
execute unless score #task_started rw.sys matches 1 run return 0
execute store result storage railway:tasks next_id int 1 run scoreboard players get #task_id rw.sys
return 1
