execute unless score #at_checks rw.sys matches 34 run return run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).physical_phase set value 1b
$data modify storage railway:tasks tasks.t$(task).report.stage set value 17
$data modify storage railway:tasks tasks.t$(task).stage_ticks set value 0
