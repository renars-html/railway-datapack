scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "bound_dwell_reload"
$execute store result score #pt_epoch rw.sys run data get storage railway:tasks tasks.t$(task).bound_epoch
execute if score #pt_epoch rw.sys = #epoch rw.sys run return 1
$execute store result score #pt_pos rw.sys run data get storage railway:tasks tasks.t$(task).bound_pos
$execute store result score #pt_index rw.sys run data get storage railway:tasks tasks.t$(task).bound_index
$execute store result score #pt_wait rw.sys run data get storage railway:tasks tasks.t$(task).bound_wait
execute unless score @s rw.pos = #pt_pos rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute unless score @s rw.stopidx = #pt_index rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute unless score @s rw.run matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute unless score @s rw.station matches 2 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute if score @s rw.wait > #pt_wait rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "bound_service_dwell_reload"
function railway:internal/tasks/reload_verified with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
