scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "bound_manual_departure_hold"
execute unless score #stage_ticks rw.sys matches 20.. run return 1
$execute store result score #pt_pos rw.sys run data get storage railway:tasks tasks.t$(task).bound_pos
execute unless score @s rw.pos = #pt_pos rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute unless score @s rw.run matches 0 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "bound_manual_hold_retains_service"
execute store result score #pt_ok rw.sys run function railway:internal/movement/control_start with storage railway:task_work ctx
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
