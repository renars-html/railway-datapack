execute store result storage railway:traffic_work ctx.geometry int 1 run scoreboard players get @s rw.geom
execute store result storage railway:traffic_work ctx.train int 1 run scoreboard players get @s rw.train
scoreboard players set #tr_i rw.sys 0
function railway:internal/traffic/release_owned with storage railway:traffic_work ctx
scoreboard players set @s rw.traffic 0
scoreboard players set @s rw.trwait 0
