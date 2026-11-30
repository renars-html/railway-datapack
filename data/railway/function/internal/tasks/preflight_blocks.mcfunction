execute if score #tr_i rw.sys matches 8.. run return 1
execute store result storage railway:task_work ctx.block int 1 run scoreboard players get #tr_i rw.sys
function railway:internal/tasks/preflight_block with storage railway:task_work ctx
scoreboard players add #tr_i rw.sys 1
return run function railway:internal/tasks/preflight_blocks with storage railway:task_work ctx
