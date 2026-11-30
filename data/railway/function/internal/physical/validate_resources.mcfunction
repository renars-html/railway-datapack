execute if score #pl_i rw.sys matches 8.. run return 1
execute store result storage railway:physical_work ctx.index int 1 run scoreboard players get #pl_i rw.sys
function railway:internal/physical/read_resource with storage railway:physical_work ctx
scoreboard players add #pl_i rw.sys 1
return run function railway:internal/physical/validate_resources
