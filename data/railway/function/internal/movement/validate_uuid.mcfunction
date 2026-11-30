execute unless score @s rw.car matches 0..63 run return run function railway:internal/movement/invalid_member
# Copy the exact slot, then match a named compound. Never accept a stale prior slot.
data modify storage railway:scratch member_check set value {}
$data modify storage railway:scratch member_check set from storage railway:state trains.t$(id).carts[$(index)]
$execute unless data storage railway:scratch member_check{index:$(index)} run return run function railway:internal/movement/invalid_member
execute unless data storage railway:scratch member_check.uuid run return run function railway:internal/movement/invalid_member
execute unless data entity @s UUID run return run function railway:internal/movement/invalid_member
data modify storage railway:scratch expected_uuid set from storage railway:scratch member_check.uuid
# Unchanged data means the exact entity UUID equals its persistent slot UUID.
execute store success score #different rw.sys run data modify storage railway:scratch expected_uuid set from entity @s UUID
execute unless score #different rw.sys matches 0 run return run function railway:internal/movement/invalid_member
return 1
