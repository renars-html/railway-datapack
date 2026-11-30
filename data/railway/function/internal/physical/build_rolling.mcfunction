execute if score #pl_i rw.sys matches 8.. run return 1
scoreboard players operation #pl_pid rw.sys = #pl_first rw.sys
scoreboard players operation #pl_pid rw.sys += #pl_i rw.sys
scoreboard players add #pl_pid rw.sys 8
execute store result storage railway:physical_work ctx.plan int 1 run scoreboard players get #pl_pid rw.sys
function railway:internal/physical/new_window with storage railway:physical_work ctx
scoreboard players operation #pl_j rw.sys = #pl_i rw.sys
scoreboard players set #pl_added rw.sys 0
# Forward-only authority. The occupied rear survives the handover merge.
scoreboard players operation #pl_window rw.sys = #pl_forward rw.sys
scoreboard players add #pl_window rw.sys 1
execute if score #pl_window rw.sys matches 9.. run scoreboard players set #pl_window rw.sys 8
function railway:internal/physical/window_step
scoreboard players add #pl_i rw.sys 1
return run function railway:internal/physical/build_rolling
