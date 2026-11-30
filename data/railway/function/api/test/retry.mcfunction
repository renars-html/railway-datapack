data modify storage railway:api result set value {ok:0b,error:"Creative Overworld; finished failed fleet task, no active task/compiler. Existing UUID members must be loaded; retained grants are never bypassed."}
execute unless entity @s[type=minecraft:player,gamemode=creative] run return 0
execute unless dimension minecraft:overworld run return 0
execute if data storage railway:tasks active run return 0
execute if data storage railway:routes active_job run return 0
execute if data storage railway:geometry active_job run return 0
execute if data storage railway:graph active_job run return 0
$data modify storage railway:retry_work raw set value {task:$(task)}
scoreboard players set #retry_task rw.sys 0
execute store result score #retry_task rw.sys run data get storage railway:retry_work raw.task
execute unless score #retry_task rw.sys matches 1..2147483646 run return 0
execute store result storage railway:retry_work ctx.task int 1 run scoreboard players get #retry_task rw.sys
execute store result score #retry_ok rw.sys run function railway:internal/tasks/retry_fleet with storage railway:retry_work ctx
execute unless score #retry_ok rw.sys matches 1 run data modify storage railway:api result.ok set value 0b
execute unless score #retry_ok rw.sys matches 1 unless data storage railway:api result.error run data modify storage railway:api result.error set value "Recovery prerequisites not met; repair remains held."
execute unless score #retry_ok rw.sys matches 1 run tellraw @s [{"text":"[Railway] Retry held: ","color":"red"},{"type":"nbt","source":"storage","storage":"railway:api","nbt":"result","interpret":false}]
return run scoreboard players get #retry_ok rw.sys
