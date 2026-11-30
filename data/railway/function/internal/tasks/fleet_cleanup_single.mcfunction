$execute unless data storage railway:tasks tasks.t$(task).authority_network run return 1
$data modify storage railway:physical_test cleanup set value {task:$(task),id:$(id)}
$data modify storage railway:physical_test cleanup.network set from storage railway:tasks tasks.t$(task).authority_network
execute store result score #pt_clean rw.sys run function railway:internal/tasks/physical_cleanup_controller with storage railway:physical_test cleanup
execute unless score #pt_clean rw.sys matches 1 run return run function railway:internal/tasks/fleet_cleanup_pending with storage railway:task_work ctx
return 1
