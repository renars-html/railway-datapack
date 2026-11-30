$data modify storage railway:physical_work item set value {network:$(network)}
$data modify storage railway:physical_work item.resource set from storage railway:physical_work raw.resources[$(index)]
scoreboard players operation #pl_pid rw.sys = #pl_first rw.sys
scoreboard players operation #pl_pid rw.sys += #pl_i rw.sys
execute store result storage railway:physical_work item.plan int 1 run scoreboard players get #pl_pid rw.sys
scoreboard players set #pl_resource rw.sys 0
execute store result score #pl_resource rw.sys run data get storage railway:physical_work item.resource
execute unless score #pl_resource rw.sys matches 1..64 run return run scoreboard players set #pl_ok rw.sys 0
execute store result storage railway:physical_work ctx.resource int 1 run scoreboard players get #pl_resource rw.sys
execute store result storage railway:physical_work ctx.plan int 1 run scoreboard players get #pl_pid rw.sys
function railway:internal/physical/validate_resource with storage railway:physical_work ctx
scoreboard players add #pl_pid rw.sys 8
execute store result storage railway:physical_work ctx.plan int 1 run scoreboard players get #pl_pid rw.sys
function railway:internal/physical/validate_plan_free with storage railway:physical_work ctx
