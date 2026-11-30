$execute unless data storage railway:tasks tasks.t$(task){physical_phase:1b} run return 0
$execute unless data storage railway:tasks tasks.t$(task).report{physical_cleanup_pending:1b} run return 0
$data modify storage railway:task_work ctx set value {task:$(task)}
$data modify storage railway:task_work ctx.id set from storage railway:tasks tasks.t$(task).report.train
$data modify storage railway:task_work ctx.original set from storage railway:tasks tasks.t$(task).original_route
$data modify storage railway:task_work ctx.geometry set from storage railway:tasks tasks.t$(task).original_geometry
return run function railway:internal/tasks/physical_cleanup_dispatch with storage railway:task_work ctx
