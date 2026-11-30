$execute unless data storage railway:tasks tasks.t$(task).fleet.peer run return run function railway:internal/tasks/fleet_cleanup_single with storage railway:task_work ctx
$data modify storage railway:fleet_work cleanup set value {task:$(task),id:$(id)}
$data modify storage railway:fleet_work cleanup.network set from storage railway:tasks tasks.t$(task).authority_network
$data modify storage railway:fleet_work cleanup.peer set from storage railway:tasks tasks.t$(task).fleet.peer
execute store result score #pt_clean rw.sys run function railway:internal/tasks/fleet_cleanup_pair with storage railway:fleet_work cleanup
execute unless score #pt_clean rw.sys matches 1 run return run function railway:internal/tasks/fleet_cleanup_pending with storage railway:task_work ctx
return 1
