execute if score #tr_i rw.sys matches 8.. run return 1
execute store result storage railway:traffic_work ctx.block int 1 run scoreboard players get #tr_i rw.sys
function railway:internal/traffic/release_one with storage railway:traffic_work ctx
scoreboard players add #tr_i rw.sys 1
return run function railway:internal/traffic/release_owned with storage railway:traffic_work ctx
