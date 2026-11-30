scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "bound_signal_departure_hold"
execute unless score @s rw.wait matches 0 run return 1
execute unless score #stage_ticks rw.sys matches 80.. run return 1
$execute store result score #pt_pos rw.sys run data get storage railway:tasks tasks.t$(task).bound_pos
execute unless score @s rw.pos = #pt_pos rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute unless score @s rw.vel matches 0 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute unless score @s rw.run matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "bound_signal_blocks_departure"
function railway:internal/movement/control_stop with storage railway:task_work ctx
scoreboard players set @s rw.signal 0
function railway:internal/tasks/next with storage railway:task_work ctx
