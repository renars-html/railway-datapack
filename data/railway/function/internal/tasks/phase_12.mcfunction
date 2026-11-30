scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "emergency_override"
execute unless score @s rw.override matches 1 run return run function railway:internal/tasks/hold_fail with storage railway:task_work ctx
function railway:internal/geometry/read_selected_factor
execute unless score @s rw.vel = #selected_max rw.sys run return run function railway:internal/tasks/hold_fail with storage railway:task_work ctx
execute unless score #stage_ticks rw.sys matches 10.. run return 1
function railway:internal/movement/control_emergency_stop with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
