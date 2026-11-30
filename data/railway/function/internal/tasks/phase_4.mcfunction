scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "reload_recovery"
$execute store result score #reload_epoch rw.sys run data get storage railway:tasks tasks.t$(task).reload_epoch
execute if score #epoch rw.sys = #reload_epoch rw.sys run return 1
$execute store result score #reload_pos rw.sys run data get storage railway:tasks tasks.t$(task).reload_pos
$execute store result score #reload_index rw.sys run data get storage railway:tasks tasks.t$(task).reload_index
$execute store result score #reload_wait rw.sys run data get storage railway:tasks tasks.t$(task).reload_wait
execute unless score @s rw.pos = #reload_pos rw.sys run return run function railway:internal/tasks/reload_fail with storage railway:task_work ctx
execute unless score @s rw.stopidx = #reload_index rw.sys run return run function railway:internal/tasks/reload_fail with storage railway:task_work ctx
execute unless score @s rw.station matches 2 run return run function railway:internal/tasks/reload_fail with storage railway:task_work ctx
execute unless score @s rw.run matches 1 run return run function railway:internal/tasks/reload_fail with storage railway:task_work ctx
execute if score @s rw.wait > #reload_wait rw.sys run return run function railway:internal/tasks/reload_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "reload_dwell_preserved"
function railway:internal/tasks/reload_verified with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
