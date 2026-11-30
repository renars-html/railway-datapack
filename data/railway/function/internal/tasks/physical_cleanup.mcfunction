$execute if data storage railway:tasks tasks.t$(task){fleet_phase:1b} run return run function railway:internal/tasks/fleet_cleanup with storage railway:task_work ctx
$execute unless data storage railway:tasks tasks.t$(task).authority_network run return 1
$data modify storage railway:physical_test cleanup set value {task:$(task),id:$(id)}
$data modify storage railway:physical_test cleanup.network set from storage railway:tasks tasks.t$(task).authority_network
execute store result score #pt_clean rw.sys run function railway:internal/tasks/physical_cleanup_controller with storage railway:physical_test cleanup
$execute unless score #pt_clean rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.needs_manual set value 1b
$execute unless score #pt_clean rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.physical_cleanup_pending set value 1b
$execute unless score #pt_clean rw.sys matches 1 if data storage railway:tasks tasks.t$(task).report{state:"passed"} run data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
$execute unless score #pt_clean rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.error set value "Physical test ownership retained; repair the loaded train and use api/task/cleanup for this task."
return run scoreboard players get #pt_clean rw.sys
