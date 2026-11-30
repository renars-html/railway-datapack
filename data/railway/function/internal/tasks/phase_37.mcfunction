scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "fleet_normal_braking"
execute unless score @s rw.vel matches 0 run return 1
$data modify storage railway:fleet_work stopped set value {task:$(task)}
$data modify storage railway:fleet_work stopped.peer set from storage railway:tasks tasks.t$(task).fleet.peer
scoreboard players set #ft_entered rw.sys 0
function railway:internal/tasks/fleet_both_stopped with storage railway:fleet_work stopped
execute unless score #ft_entered rw.sys matches 1 run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
