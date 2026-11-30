execute if score #pl_edge_index rw.sys >= #pl_edge_count rw.sys run return 1
execute store result storage railway:physical_work ctx.edge_index int 1 run scoreboard players get #pl_edge_index rw.sys
function railway:internal/physical/simple_read with storage railway:physical_work ctx
scoreboard players add #pl_edge_index rw.sys 1
return run function railway:internal/physical/simple_step with storage railway:physical_work ctx
