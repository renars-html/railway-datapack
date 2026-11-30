$execute store result score #pl_edge_id rw.sys run data get storage railway:graph paths.p$(path).edges[$(edge_index)]
execute unless score #pl_edge_id rw.sys matches 1..256 run return run scoreboard players set #pl_simple rw.sys 0
execute store result storage railway:physical_work edge_id.edge int 1 run scoreboard players get #pl_edge_id rw.sys
function railway:internal/physical/simple_seen with storage railway:physical_work edge_id
