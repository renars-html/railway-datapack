execute if score #tr_i rw.sys matches 8.. run return 1
scoreboard players operation #tr_start rw.sys = #tr_i rw.sys
scoreboard players operation #tr_start rw.sys *= #tr_length rw.sys
scoreboard players operation #tr_start rw.sys /= #eight rw.sys
scoreboard players operation #tr_end rw.sys = #tr_i rw.sys
scoreboard players add #tr_end rw.sys 1
scoreboard players operation #tr_end rw.sys *= #tr_length rw.sys
scoreboard players operation #tr_end rw.sys /= #eight rw.sys
execute store result storage railway:traffic_work ctx.block int 1 run scoreboard players get #tr_i rw.sys
function railway:internal/traffic/store_block with storage railway:traffic_work ctx
scoreboard players add #tr_i rw.sys 1
return run function railway:internal/traffic/compile_block with storage railway:traffic_work ctx
