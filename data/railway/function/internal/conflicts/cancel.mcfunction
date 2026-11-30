$execute unless data storage railway:conflicts active_job{id:$(id)} run return 0
$data modify storage railway:conflicts maps.m$(id).state set value "cancelled"
data remove storage railway:conflicts job
data remove storage railway:conflicts active_job
data modify storage railway:api result set value {ok:1b}
return 1
