$execute unless data storage railway:authority networks.n$(network) run return 0
$data modify storage railway:api result set from storage railway:authority networks.n$(network)
data modify storage railway:api result.ok set value 1b
tellraw @s [{"text":"[Railway] Authority network: "},{"type":"nbt","source":"storage","storage":"railway:api","nbt":"result","interpret":false}]
return 1
