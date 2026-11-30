execute if score #pt_resource rw.sys matches 9.. run return 1
execute store result storage railway:physical_test ctx.resource int 1 run scoreboard players get #pt_resource rw.sys
function railway:internal/tasks/physical_resource with storage railway:physical_test ctx
scoreboard players add #pt_resource rw.sys 1
return run function railway:internal/tasks/physical_resources
