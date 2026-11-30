execute if data storage railway:tasks fleet_pool run return run function railway:internal/tasks/fleet_reuse_pool with storage railway:fleet_work ctx
scoreboard players set #selected rw.sys 0
execute store result score #selected rw.sys run data get storage railway:state next_train
execute if score #selected rw.sys matches 2147483646.. run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
scoreboard players add #selected rw.sys 1
execute store result storage railway:state next_train int 1 run scoreboard players get #selected rw.sys
execute store result storage railway:fleet_work ctx.peer int 1 run scoreboard players get #selected rw.sys
function railway:internal/tasks/fleet_create_pool with storage railway:fleet_work ctx
