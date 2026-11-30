$execute unless data storage railway:conflict_work query_raw{id:$(id)} run return 0
$execute unless data storage railway:conflicts maps.m$(id) run return 0
$data modify storage railway:api result set from storage railway:conflicts maps.m$(id)
data remove storage railway:api result.cells
data remove storage railway:api result.resources
data remove storage railway:api result.resource_ids
data remove storage railway:api result.paths
data modify storage railway:api result.ok set value 1b
tellraw @s [{"text":"[Railway] Conflict map: "},{"type":"nbt","source":"storage","storage":"railway:api","nbt":"result","interpret":false}]
return 1
