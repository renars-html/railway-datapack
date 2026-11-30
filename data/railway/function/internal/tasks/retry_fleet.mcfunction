$execute unless data storage railway:retry_work raw{task:$(task)} run return 0
$execute unless data storage railway:tasks tasks.t$(task).report{state:"failed",scope:"fleet"} run return 0
$data modify storage railway:retry_work ctx.train set from storage railway:tasks tasks.t$(task).report.train
$execute if data storage railway:tasks tasks.t$(task).report{physical_cleanup_pending:1b} run function railway:api/task/cleanup with storage railway:retry_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{physical_cleanup_pending:1b} store result score #retry_repaired rw.sys run function railway:internal/tasks/repair_placement_prepare with storage railway:retry_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{physical_cleanup_pending:1b} run return 0
execute store result score #retry_ok rw.sys run function railway:api/test/fleet with storage railway:retry_work ctx
execute unless score #retry_ok rw.sys matches 1 run return 0
$data modify storage railway:api result.retried_from set value $(task)
return 1
