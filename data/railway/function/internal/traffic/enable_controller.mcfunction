execute store result storage railway:traffic_work ctx.geometry int 1 run scoreboard players get @s rw.geom
execute store result score #tr_ready rw.sys run function railway:internal/traffic/ensure_path with storage railway:traffic_work ctx
execute unless score #tr_ready rw.sys matches 1 run return 0
scoreboard players set @s rw.traffic 1
scoreboard players set @s rw.trwait 0
return 1
