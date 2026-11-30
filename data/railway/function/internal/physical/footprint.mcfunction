$execute unless data storage railway:authority networks.n$(network).clients.c$(train){state:"granted"} run return 0
$execute if data storage railway:authority networks.n$(network).clients.c$(train).pending{state:"granting"} run return 0
scoreboard players operation #pa_rear rw.sys = @s rw.count
scoreboard players remove #pa_rear rw.sys 1
scoreboard players operation #pa_rear rw.sys *= #offset rw.dev
scoreboard players operation #pa_rear rw.sys *= #thousand rw.sys
scoreboard players operation #pa_rear rw.sys *= #negative rw.sys
scoreboard players operation #pa_rear rw.sys += @s rw.pos
scoreboard players operation #pa_rear rw.sys -= #pa_margin rw.sys
scoreboard players operation #pa_rear rw.sys %= #pa_length rw.sys
execute if score #pa_rear rw.sys matches ..-1 run scoreboard players operation #pa_rear rw.sys += #pa_length rw.sys
scoreboard players operation #pa_front rw.sys = @s rw.pos
scoreboard players operation #pa_front rw.sys += #pa_margin rw.sys
scoreboard players operation #pa_front rw.sys %= #pa_length rw.sys
data modify storage railway:physical_work occupied set value {}
scoreboard players set #pa_valid rw.sys 1
scoreboard players set #pa_available rw.sys -1
scoreboard players set #pa_i rw.sys 0
function railway:internal/physical/scan with storage railway:physical_work ctx
return run scoreboard players get #pa_valid rw.sys
