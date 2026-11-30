execute unless score @s rw.vel matches 0 run return run function railway:internal/tasks/station_fail with storage railway:task_work ctx
execute unless score @s rw.remain matches 0 run return run function railway:internal/tasks/station_fail with storage railway:task_work ctx
execute store result storage railway:task_work ctx.route int 1 run scoreboard players get @s rw.route
scoreboard players operation #arrival_index rw.sys = @s rw.stopidx
scoreboard players remove #arrival_index rw.sys 1
function railway:internal/tasks/arrival_target with storage railway:task_work ctx
