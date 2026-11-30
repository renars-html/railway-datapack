scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "fleet_shared_circuit"
$execute store result score #ft_primary_distance rw.sys run data get storage railway:tasks tasks.t$(task).fleet.primary_distance
$execute store result score #ft_peer_distance rw.sys run data get storage railway:tasks tasks.t$(task).fleet.peer_distance
execute unless score #ft_primary_distance rw.sys >= #pa_length rw.sys run return 1
execute unless score #ft_peer_distance rw.sys >= #pa_length rw.sys run return 1
$execute unless data storage railway:tasks tasks.t$(task).fleet{transfer:1b} run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_real_tail_to_follower_transfer"
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_both_complete_shared_loop"
function railway:internal/movement/control_stop with storage railway:task_work ctx
$data modify storage railway:fleet_work stop set value {task:$(task)}
$data modify storage railway:fleet_work stop.id set from storage railway:tasks tasks.t$(task).fleet.peer
function railway:internal/tasks/fleet_stop_peer with storage railway:fleet_work stop
function railway:internal/tasks/next with storage railway:task_work ctx
