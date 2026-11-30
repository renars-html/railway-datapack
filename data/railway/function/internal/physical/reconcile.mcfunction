execute if score #pa_i rw.sys matches 8.. run return 1
execute store result storage railway:physical_work ctx.index int 1 run scoreboard players get #pa_i rw.sys
function railway:internal/physical/reconcile_read with storage railway:physical_work ctx
scoreboard players add #pa_i rw.sys 1
return run function railway:internal/physical/reconcile with storage railway:physical_work ctx
