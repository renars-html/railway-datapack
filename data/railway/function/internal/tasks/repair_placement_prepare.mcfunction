data modify storage railway:api result set value {ok:0b,error:"Retained placement cannot yet be repaired; no resources were released.",repair_stage:"journal"}
$execute unless data storage railway:tasks tasks.t$(task).report{scope:"fleet",suite:20,stage:32,checks_passed:2} run return 0
$execute unless data storage railway:tasks tasks.t$(task){fleet_phase:1b,physical_phase:1b} run return 0
$data modify storage railway:repair_work ctx set value {task:$(task)}
$data modify storage railway:repair_work ctx.id set from storage railway:tasks tasks.t$(task).report.train
$data modify storage railway:repair_work ctx.peer set from storage railway:tasks tasks.t$(task).fleet.peer
$data modify storage railway:repair_work ctx.network set from storage railway:tasks tasks.t$(task).authority_network
$data modify storage railway:repair_work ctx.path set from storage railway:tasks tasks.t$(task).original_geometry
execute store result score #repair_ok rw.sys run function railway:internal/tasks/repair_placement with storage railway:repair_work ctx
execute unless score #repair_ok rw.sys matches 1 run return 0
execute store result score #repair_ok rw.sys run function railway:api/task/cleanup with storage railway:retry_work ctx
execute unless score #repair_ok rw.sys matches 1 run return 0
$data modify storage railway:tasks tasks.t$(task).report.placement_repaired set value 1b
$data modify storage railway:tasks tasks.t$(task).report.repair_suite set value 21
return 1
