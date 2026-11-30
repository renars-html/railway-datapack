$execute unless data storage railway:conflict_work raw{first:$(first),second:$(second),tile:$(tile)} run return 0
$data modify storage railway:physical_work ctx set value {path:$(first)}
execute store result score #cm_valid rw.sys run function railway:internal/conflicts/validate_path with storage railway:physical_work ctx
execute unless score #cm_valid rw.sys matches 1 run return 0
scoreboard players operation #cm_graph rw.sys = #cm_path_graph rw.sys
$data modify storage railway:physical_work ctx set value {path:$(second)}
execute store result score #cm_valid rw.sys run function railway:internal/conflicts/validate_path with storage railway:physical_work ctx
execute unless score #cm_valid rw.sys matches 1 run return 0
execute unless score #cm_graph rw.sys = #cm_path_graph rw.sys run return 0
execute store result storage railway:conflict_work ctx.graph int 1 run scoreboard players get #cm_graph rw.sys
execute store result score #cm_source_ok rw.sys run function railway:internal/conflicts/source_profile with storage railway:conflict_work ctx
execute unless score #cm_source_ok rw.sys matches 1 run return 0
execute if score #cm_first rw.sys > #cm_second rw.sys run function railway:internal/conflicts/sort
execute store result storage railway:conflict_work ctx.first int 1 run scoreboard players get #cm_first rw.sys
execute store result storage railway:conflict_work ctx.second int 1 run scoreboard players get #cm_second rw.sys
execute store result storage railway:conflict_work ctx.graph int 1 run scoreboard players get #cm_graph rw.sys
return run function railway:internal/conflicts/queue with storage railway:conflict_work ctx
