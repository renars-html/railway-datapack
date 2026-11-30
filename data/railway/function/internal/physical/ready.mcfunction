execute if score @s rw.authhalt matches 1 run return 0
execute if score @s rw.authdirty matches 1 run return 0
execute store result storage railway:physical_work ctx.network int 1 run scoreboard players get @s rw.auth
execute store result storage railway:physical_work ctx.train int 1 run scoreboard players get @s rw.train
execute store result score #pa_ready rw.sys run function railway:internal/physical/check_layout with storage railway:physical_work ctx
execute unless score #pa_ready rw.sys matches 1 run return 0
return run function railway:internal/physical/footprint with storage railway:physical_work ctx
