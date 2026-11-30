execute if score #pl_i rw.sys matches 16.. run return 1
scoreboard players operation #pl_pid rw.sys = #pl_first rw.sys
scoreboard players operation #pl_pid rw.sys += #pl_i rw.sys
execute store result storage railway:physical_work ctx.plan int 1 run scoreboard players get #pl_pid rw.sys
function railway:internal/physical/publish_plan with storage railway:physical_work ctx
scoreboard players add #pl_i rw.sys 1
return run function railway:internal/physical/publish
