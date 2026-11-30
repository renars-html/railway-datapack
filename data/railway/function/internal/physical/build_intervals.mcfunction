execute if score #pl_i rw.sys matches 8.. run return 1
scoreboard players operation #pl_start rw.sys = #pl_i rw.sys
scoreboard players operation #pl_start rw.sys *= #pl_length rw.sys
scoreboard players operation #pl_start rw.sys /= #eight rw.sys
scoreboard players operation #pl_end rw.sys = #pl_i rw.sys
scoreboard players add #pl_end rw.sys 1
scoreboard players operation #pl_end rw.sys *= #pl_length rw.sys
scoreboard players operation #pl_end rw.sys /= #eight rw.sys
execute store result storage railway:physical_work ctx.index int 1 run scoreboard players get #pl_i rw.sys
function railway:internal/physical/store_interval with storage railway:physical_work ctx
scoreboard players add #pl_i rw.sys 1
return run function railway:internal/physical/build_intervals
