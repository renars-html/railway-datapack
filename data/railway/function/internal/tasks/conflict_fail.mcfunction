$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
$data modify storage railway:tasks tasks.t$(task).report.error set value "Physical conflict-map assertion failed; inspect phase, map and last API result."
$data modify storage railway:tasks tasks.t$(task).report.last_api set from storage railway:api result
$data modify storage railway:conflict_test failure set value {task:$(task)}
$data modify storage railway:conflict_test failure.map set from storage railway:tasks tasks.t$(task).conflict_map
$execute if data storage railway:tasks tasks.t$(task).conflict_map run function railway:internal/tasks/conflict_failure_map with storage railway:conflict_test failure
return 0
