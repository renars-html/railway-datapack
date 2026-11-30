$execute unless data storage railway:tasks tasks.t$(task).fleet{monitor_ready:1b} run return 1
$data modify storage railway:fleet_work monitor set value {task:$(task),id:$(id)}
$data modify storage railway:fleet_work monitor.network set from storage railway:tasks tasks.t$(task).authority_network
execute store result score #ft_ok rw.sys run function railway:internal/tasks/fleet_check_controller with storage railway:fleet_work monitor
execute unless score #ft_ok rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:fleet_work monitor.id set from storage railway:tasks tasks.t$(task).fleet.peer
function railway:internal/tasks/fleet_check_peer with storage railway:fleet_work monitor
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
$data modify storage railway:fleet_work observe set value {task:$(task),primary:$(id)}
$data modify storage railway:fleet_work observe.network set from storage railway:tasks tasks.t$(task).authority_network
$data modify storage railway:fleet_work observe.resource set from storage railway:tasks tasks.t$(task).fleet.witness
$execute if data storage railway:tasks tasks.t$(task).fleet.witness run function railway:internal/tasks/fleet_observe with storage railway:fleet_work observe
return 1
