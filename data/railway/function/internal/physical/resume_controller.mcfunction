scoreboard players set @s rw.run 0
scoreboard players set @s rw.vel 0
scoreboard players set @s rw.override 0
execute store result storage railway:physical_work ctx.network int 1 run scoreboard players get @s rw.auth
execute store result storage railway:physical_work ctx.train int 1 run scoreboard players get @s rw.train
execute store result score #pa_ready rw.sys run function railway:internal/physical/check_layout with storage railway:physical_work ctx
execute unless score #pa_ready rw.sys matches 1 run return 0
function railway:internal/physical/select_plan
function railway:internal/physical/resume_client with storage railway:physical_work ctx
scoreboard players set @s rw.authhalt 0
execute store result score #pa_ready rw.sys run function railway:internal/physical/footprint with storage railway:physical_work ctx
execute unless score #pa_ready rw.sys matches 1 run return 0
scoreboard players set @s rw.authdirty 0
function railway:internal/physical/update
return run scoreboard players get #pa_ready rw.sys
