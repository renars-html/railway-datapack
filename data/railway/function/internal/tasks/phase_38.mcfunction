scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "fleet_manual_hold"
execute unless score #stage_ticks rw.sys matches 20.. run return 1
$execute store result score #ft_pos rw.sys run data get storage railway:tasks tasks.t$(task).fleet.primary_pos
execute unless score @s rw.pos = #ft_pos rw.sys run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:fleet_work held set value {task:$(task)}
$data modify storage railway:fleet_work held.peer set from storage railway:tasks tasks.t$(task).fleet.peer
scoreboard players set #ft_entered rw.sys 0
function railway:internal/tasks/fleet_final_hold with storage railway:fleet_work held
execute unless score #ft_entered rw.sys matches 1 run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
