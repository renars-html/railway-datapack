$execute store result score #arrival_count rw.sys run data get storage railway:routes routes.r$(route).stops
scoreboard players operation #arrival_index rw.sys %= #arrival_count rw.sys
execute unless score @s rw.stopidx = #arrival_index rw.sys run function railway:internal/tasks/station_fail with storage railway:task_work ctx
