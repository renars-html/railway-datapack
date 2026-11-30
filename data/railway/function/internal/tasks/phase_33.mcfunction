scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "fleet_follow_stationary_leader"
execute unless score @s rw.authwait matches 1 run return 1
execute unless score @s rw.vel matches 0 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
execute unless score @s rw.run matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:fleet_work boundary set value {task:$(task)}
$data modify storage railway:fleet_work boundary.network set from storage railway:tasks tasks.t$(task).authority_network
$data modify storage railway:fleet_work boundary.peer set from storage railway:tasks tasks.t$(task).fleet.peer
scoreboard players set #ft_boundary rw.sys 0
scoreboard players set #ft_i rw.sys 0
function railway:internal/tasks/fleet_find_boundary
execute unless score #ft_boundary rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_follower_exact_boundary_stop"
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_disjoint_occupied_footprints"
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_stationary_leader_retains_tail"
$execute store result storage railway:tasks tasks.t$(task).fleet.epoch int 1 run scoreboard players get #epoch rw.sys
$execute store result storage railway:tasks tasks.t$(task).fleet.primary_pos int 1 run scoreboard players get @s rw.pos
function railway:internal/tasks/fleet_snapshot_peer with storage railway:fleet_work boundary
function railway:internal/tasks/next with storage railway:task_work ctx
reload
