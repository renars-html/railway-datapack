$scoreboard players set #pa_a rw.sys $(start)
$scoreboard players set #pa_b rw.sys $(end)
scoreboard players set #pa_overlap rw.sys 0
# An open front boundary allows a normal hold exactly one margin before unowned track.
execute if score #pa_rear rw.sys < #pa_front rw.sys if score #pa_a rw.sys < #pa_front rw.sys if score #pa_b rw.sys > #pa_rear rw.sys run scoreboard players set #pa_overlap rw.sys 1
execute if score #pa_rear rw.sys > #pa_front rw.sys if score #pa_a rw.sys < #pa_front rw.sys run scoreboard players set #pa_overlap rw.sys 1
execute if score #pa_rear rw.sys > #pa_front rw.sys if score #pa_b rw.sys > #pa_rear rw.sys run scoreboard players set #pa_overlap rw.sys 1
$execute if score #pa_overlap rw.sys matches 1 run data modify storage railway:physical_work occupied.r$(resource) set value 1b
$execute if score #pa_overlap rw.sys matches 1 unless data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(train)} run scoreboard players set #pa_valid rw.sys 0
$execute if data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(train)} run return 1
scoreboard players operation #pa_distance rw.sys = #pa_a rw.sys
scoreboard players operation #pa_distance rw.sys -= @s rw.pos
scoreboard players operation #pa_distance rw.sys %= #pa_length rw.sys
execute if score #pa_distance rw.sys matches ..-1 run scoreboard players operation #pa_distance rw.sys += #pa_length rw.sys
scoreboard players operation #pa_distance rw.sys -= #pa_margin rw.sys
execute if score #pa_distance rw.sys matches ..-1 run scoreboard players set #pa_distance rw.sys 0
execute if score #pa_available rw.sys matches -1 run scoreboard players operation #pa_available rw.sys = #pa_distance rw.sys
execute if score #pa_distance rw.sys < #pa_available rw.sys run scoreboard players operation #pa_available rw.sys = #pa_distance rw.sys
