scoreboard players set #pa_ready rw.sys 0
scoreboard players set @s rw.authwait 0
execute if score @s rw.override matches 1 run return run function railway:internal/physical/override
execute if score @s rw.authhalt matches 1 run return 0
execute store result storage railway:physical_work ctx.network int 1 run scoreboard players get @s rw.auth
execute store result storage railway:physical_work ctx.train int 1 run scoreboard players get @s rw.train
execute store result score #pa_ready rw.sys run function railway:internal/physical/check_layout with storage railway:physical_work ctx
execute unless score #pa_ready rw.sys matches 1 run return 0
execute store result score #pa_ready rw.sys run function railway:internal/physical/footprint with storage railway:physical_work ctx
execute unless score #pa_ready rw.sys matches 1 run return 0
function railway:internal/physical/clear_fault with storage railway:physical_work ctx
scoreboard players set @s rw.authdirty 0
scoreboard players operation @s rw.authpos = @s rw.pos
function railway:internal/physical/select_plan
# Reconcile against the committed plan before enqueueing another handover.
function railway:internal/physical/read_active with storage railway:physical_work ctx
scoreboard players set #pa_i rw.sys 0
function railway:internal/physical/reconcile with storage railway:physical_work ctx
function railway:internal/physical/request_next with storage railway:physical_work ctx
execute if score #pa_available rw.sys matches 0 if score @s rw.vel matches 0 if score @s rw.run matches 1 run scoreboard players set @s rw.authwait 1
return 1
