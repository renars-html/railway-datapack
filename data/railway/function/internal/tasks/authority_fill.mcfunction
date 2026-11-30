execute if score #at_fill rw.sys matches 33.. run return 1
scoreboard players operation #at_client rw.sys = #at_fill rw.sys
scoreboard players add #at_client rw.sys 100
execute store result storage railway:authority_test ctx.train int 1 run scoreboard players get #at_client rw.sys
function railway:internal/tasks/authority_fill_item with storage railway:authority_test ctx
scoreboard players add #at_fill rw.sys 1
return run function railway:internal/tasks/authority_fill
