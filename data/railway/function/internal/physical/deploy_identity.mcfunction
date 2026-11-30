$execute unless data storage railway:state trains.t$(id).controller run return 0
execute unless data entity @s UUID run return 0
$data modify storage railway:deploy expected_uuid set from storage railway:state trains.t$(id).controller
execute store success score #dp_changed rw.sys run data modify storage railway:deploy expected_uuid set from entity @s UUID
execute unless score #dp_changed rw.sys matches 0 run return 0
execute if score @s rw.auth matches 1.. run return 0
return 1
