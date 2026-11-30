scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "fleet_automatic_follow_restart"
execute unless score @s rw.vel matches 1.. run return 1
$data modify storage railway:fleet_work moving set value {task:$(task)}
$data modify storage railway:fleet_work moving.peer set from storage railway:tasks tasks.t$(task).fleet.peer
scoreboard players set #ft_entered rw.sys 0
function railway:internal/tasks/fleet_both_moving with storage railway:fleet_work moving
execute unless score #ft_entered rw.sys matches 1 run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
