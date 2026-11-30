function railway:internal/recovery/cancel
scoreboard players set @s rw.authhalt 1
scoreboard players set @s rw.run 0
scoreboard players set @s rw.vel 0
execute store result storage railway:authority_work ctx.network int 1 run scoreboard players get @s rw.auth
execute store result storage railway:authority_work ctx.train int 1 run scoreboard players get @s rw.train
function railway:internal/authority/suspend with storage railway:authority_work ctx
