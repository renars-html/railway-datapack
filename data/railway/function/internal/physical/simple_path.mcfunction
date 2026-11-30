$execute unless data storage railway:graph paths.p$(path){state:"ready"} run return 0
$execute store result score #pl_edge_count rw.sys run data get storage railway:graph paths.p$(path).edges
execute unless score #pl_edge_count rw.sys matches 1..16 run return 0
data modify storage railway:physical_work edge_seen set value {}
scoreboard players set #pl_edge_index rw.sys 0
scoreboard players set #pl_simple rw.sys 1
function railway:internal/physical/simple_step with storage railway:physical_work ctx
return run scoreboard players get #pl_simple rw.sys
