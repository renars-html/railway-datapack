scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "manual_hold"
execute unless score @s rw.vel matches 0 run return run function railway:internal/tasks/hold_fail with storage railway:task_work ctx
execute unless score #stage_ticks rw.sys matches 20.. run return 1
$data modify storage railway:tasks tasks.t$(task).report.checks append value "signal_and_manual_holds"
scoreboard players set @s rw.signal 1
function railway:internal/movement/control_emergency_start with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
