data modify storage railway:api result set value {ok:0b,error:"Draft network without a layout; ready simple compiled loop (no repeated edges); eight unique track resources; first_plan 1..25, count 1..64, speed .05..20, decel 2..5."}
$data modify storage railway:physical_work raw set value {network:$(network),path:$(path),resources:$(resources),first_plan:$(first_plan),count:$(count),speed:$(speed),decel:$(decel)}
scoreboard players set #pl_network rw.sys 0
scoreboard players set #pl_path rw.sys 0
scoreboard players set #pl_first rw.sys 0
scoreboard players set #pl_count rw.sys 0
execute store result score #pl_network rw.sys run data get storage railway:physical_work raw.network
execute store result score #pl_path rw.sys run data get storage railway:physical_work raw.path
execute store result score #pl_first rw.sys run data get storage railway:physical_work raw.first_plan
execute store result score #pl_count rw.sys run data get storage railway:physical_work raw.count
execute unless score #pl_network rw.sys matches 1..2147483646 run return 0
execute unless score #pl_path rw.sys matches 1..2147483646 run return 0
execute unless score #pl_first rw.sys matches 1..25 run return 0
execute unless score #pl_count rw.sys matches 1..64 run return 0
execute store result storage railway:physical_work ctx.network int 1 run scoreboard players get #pl_network rw.sys
execute store result storage railway:physical_work ctx.path int 1 run scoreboard players get #pl_path rw.sys
execute store result storage railway:physical_work ctx.first_plan int 1 run scoreboard players get #pl_first rw.sys
execute store result storage railway:physical_work ctx.count int 1 run scoreboard players get #pl_count rw.sys
return run function railway:internal/physical/compile with storage railway:physical_work ctx
