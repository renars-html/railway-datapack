execute unless entity @s[type=minecraft:player,gamemode=creative] run return 0
execute if data storage railway:tasks active run return 0
execute if data storage railway:routes active_job run return 0
execute if data storage railway:geometry active_job run return 0
execute if data storage railway:graph active_job run return 0
$data modify storage railway:scratch request set value {train:$(train)}
scoreboard players set #selected rw.sys 0
execute store result score #selected rw.sys run data get storage railway:scratch request.train
execute store result storage railway:scratch ctx.id int 1 run scoreboard players get #selected rw.sys
execute store result score #valid rw.sys run function railway:internal/registry/select with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 run return 0
return run function railway:internal/tasks/start with storage railway:scratch ctx
