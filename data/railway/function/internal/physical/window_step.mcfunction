execute if score #pl_added rw.sys >= #pl_window rw.sys run return 1
execute store result storage railway:physical_work ctx.resource_index int 1 run scoreboard players get #pl_j rw.sys
function railway:internal/physical/window_read with storage railway:physical_work ctx
scoreboard players add #pl_j rw.sys 1
scoreboard players operation #pl_j rw.sys %= #eight rw.sys
scoreboard players add #pl_added rw.sys 1
return run function railway:internal/physical/window_step
