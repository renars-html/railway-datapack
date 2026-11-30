$execute unless data storage railway:authority networks.n$(network){state:"draft"} run return 0
$execute store result score #au_count rw.sys run data get storage railway:authority networks.n$(network).resource_ids
execute unless score #au_count rw.sys matches 1..64 run return 0
$execute store result score #au_count rw.sys run data get storage railway:authority networks.n$(network).plan_ids
execute unless score #au_count rw.sys matches 1..32 run return 0
execute store result score #au_count rw.sys run data get storage railway:authority active
$execute if data storage railway:authority networks.n$(network){kind:"runtime"} unless score #au_count rw.sys matches ..15 run return 0
$data modify storage railway:authority networks.n$(network).state set value "ready"
$execute if data storage railway:authority networks.n$(network){kind:"runtime"} run data modify storage railway:authority active append value {network:$(network)}
data modify storage railway:api result set value {ok:1b}
return 1
