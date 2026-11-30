scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "conflict_geometry_ready"
$data modify storage railway:conflict_test wait set value {task:$(task),first:$(geometry)}
$data modify storage railway:conflict_test wait.path set from storage railway:tasks tasks.t$(task).alternate_path
scoreboard players set #ct_entered rw.sys 0
function railway:internal/tasks/conflict_queue_map with storage railway:conflict_test wait
execute unless score #ct_entered rw.sys matches 1 run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
