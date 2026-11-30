execute if score @s rw.authhalt matches 1 run return run scoreboard players set #target rw.sys 0
execute if score @s rw.authdirty matches 1 run return run scoreboard players set #target rw.sys 0
scoreboard players operation #tr_available rw.sys = #pa_available rw.sys
function railway:internal/traffic/limit
