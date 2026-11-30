$execute store result score #ct_count rw.sys run data get storage railway:conflicts maps.m$(map).resource_count
execute unless score #ct_count rw.sys matches 1..64 run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_bounded_ready_map"
$execute store result storage railway:tasks tasks.t$(task).report.map_cells int 1 run scoreboard players get #ct_count rw.sys
scoreboard players set #ct_shared rw.sys 0
scoreboard players set #ct_first rw.sys 0
scoreboard players set #ct_second rw.sys 0
scoreboard players set #ct_i rw.sys 0
function railway:internal/tasks/conflict_scan with storage railway:conflict_test inspect
execute unless score #ct_shared rw.sys matches 1..64 run return 0
execute unless score #ct_first rw.sys matches 1..64 run return 0
execute unless score #ct_second rw.sys matches 1..64 run return 0
$execute store result storage railway:tasks tasks.t$(task).conflict_shared int 1 run scoreboard players get #ct_shared rw.sys
$execute store result storage railway:tasks tasks.t$(task).conflict_first int 1 run scoreboard players get #ct_first rw.sys
$execute store result storage railway:tasks tasks.t$(task).conflict_second int 1 run scoreboard players get #ct_second rw.sys
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_shared_and_private_cells"
$data modify storage railway:conflict_test cached_request set value {first:$(second),second:$(first),tile:12}
execute store result score #ct_ok rw.sys run function railway:api/conflict/compile with storage railway:conflict_test cached_request
execute unless score #ct_ok rw.sys matches 1 run return 0
$execute unless data storage railway:api result{map:$(map),state:"ready",cached:1b,created:0b} run return 0
execute if data storage railway:conflicts active_job run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_canonical_cache_reused"
return 1
