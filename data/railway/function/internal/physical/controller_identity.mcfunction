$execute unless data storage railway:state trains.t$(train).controller run return 0
execute unless data entity @s UUID run return 0
$data modify storage railway:physical_work controller_uuid set from storage railway:state trains.t$(train).controller
execute store success score #pa_uuid_changed rw.sys run data modify storage railway:physical_work controller_uuid set from entity @s UUID
execute unless score #pa_uuid_changed rw.sys matches 0 run return 0
scoreboard players set #pa_active_count rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(train)}] run scoreboard players add #pa_active_count rw.sys 1
execute unless score #pa_active_count rw.sys matches 1 run return 0
return 1
