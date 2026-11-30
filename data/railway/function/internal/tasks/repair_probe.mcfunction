$scoreboard players set #repair_pos rw.sys $(pos)
execute unless score #repair_pos rw.sys matches 0.. run return 0
execute if score #repair_pos rw.sys >= #pa_length rw.sys run return 0
scoreboard players operation #repair_old_pos rw.sys = @s rw.pos
scoreboard players operation @s rw.pos = #repair_pos rw.sys
$data modify storage railway:physical_work ctx set value {network:$(network),train:$(id)}
execute store result score #repair_owned rw.sys run function railway:internal/physical/footprint with storage railway:physical_work ctx
scoreboard players operation @s rw.pos = #repair_old_pos rw.sys
return run scoreboard players get #repair_owned rw.sys
