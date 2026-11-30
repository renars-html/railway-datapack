execute store result score #tr_ready rw.sys run function railway:internal/traffic/ready
execute unless score #tr_ready rw.sys matches 1 run return run function railway:internal/routes/runtime_fault
execute store result storage railway:traffic_work ctx.train int 1 run scoreboard players get @s rw.train
scoreboard players operation #tr_span rw.sys = @s rw.count
scoreboard players remove #tr_span rw.sys 1
scoreboard players operation #tr_span rw.sys *= #offset rw.dev
scoreboard players operation #tr_span rw.sys *= #thousand rw.sys
scoreboard players operation #tr_rear rw.sys = @s rw.pos
scoreboard players operation #tr_rear rw.sys -= #tr_span rw.sys
scoreboard players remove #tr_rear rw.sys 5000
scoreboard players operation #tr_rear rw.sys %= #fine_length rw.sys
execute if score #tr_rear rw.sys matches ..-1 run scoreboard players operation #tr_rear rw.sys += #fine_length rw.sys
scoreboard players operation #tr_front rw.sys = @s rw.pos
scoreboard players add #tr_front rw.sys 5000
scoreboard players operation #tr_front rw.sys %= #fine_length rw.sys
scoreboard players set #tr_available rw.sys -1
scoreboard players set #tr_i rw.sys 0
scoreboard players set #tr_fault rw.sys 0
function railway:internal/traffic/scan with storage railway:traffic_work ctx
execute if score #tr_fault rw.sys matches 1 if score @s rw.override matches 0 run function railway:internal/traffic/fault with storage railway:scratch ctx
scoreboard players set @s rw.trwait 0
execute if score #tr_available rw.sys matches 0 if score @s rw.vel matches 0 run scoreboard players set @s rw.trwait 1
