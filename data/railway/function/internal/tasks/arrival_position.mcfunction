$execute store result score #arrival_target rw.sys run data get storage railway:routes routes.r$(route).stops[$(index)].sample
scoreboard players operation #arrival_target rw.sys *= #thousand rw.sys
scoreboard players operation #arrival_offset rw.sys = @s rw.count
scoreboard players remove #arrival_offset rw.sys 1
scoreboard players operation #arrival_offset rw.sys *= #offset rw.dev
scoreboard players operation #arrival_offset rw.sys *= #thousand rw.sys
scoreboard players operation #arrival_offset rw.sys /= #two rw.sys
scoreboard players operation #arrival_target rw.sys += #arrival_offset rw.sys
scoreboard players operation #arrival_target rw.sys %= #fine_length rw.sys
execute unless score @s rw.pos = #arrival_target rw.sys run function railway:internal/tasks/station_fail with storage railway:task_work ctx
