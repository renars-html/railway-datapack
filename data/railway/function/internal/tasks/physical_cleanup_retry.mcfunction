execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:task_work ctx
execute store result score #pt_clean rw.sys run function railway:internal/tasks/physical_cleanup with storage railway:task_work ctx
execute unless score #pt_clean rw.sys matches 1 run return 0
$data remove storage railway:tasks tasks.t$(task).report.needs_manual
function railway:internal/tasks/restore with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.cleanup_completed set value 1b
return 1
