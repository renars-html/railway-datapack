execute if score #pl_i rw.sys matches 8.. run return 1
scoreboard players operation #pl_pid rw.sys = #pl_first rw.sys
scoreboard players operation #pl_pid rw.sys += #pl_i rw.sys
execute store result storage railway:physical_work ctx.plan int 1 run scoreboard players get #pl_pid rw.sys
function railway:internal/physical/new_window with storage railway:physical_work ctx
scoreboard players operation #pl_j rw.sys = #pl_i rw.sys
scoreboard players operation #pl_j rw.sys -= #pl_rear rw.sys
scoreboard players operation #pl_j rw.sys %= #eight rw.sys
execute if score #pl_j rw.sys matches ..-1 run scoreboard players add #pl_j rw.sys 8
scoreboard players set #pl_added rw.sys 0
function railway:internal/physical/window_step
scoreboard players add #pl_i rw.sys 1
return run function railway:internal/physical/build_windows
