scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "conflict_reload_resume"
$execute store result score #ct_epoch rw.sys run data get storage railway:tasks tasks.t$(task).conflict_epoch
execute if score #ct_epoch rw.sys = #epoch rw.sys run return 1
$data modify storage railway:conflict_test checkpoint set value {task:$(task)}
$data modify storage railway:conflict_test checkpoint.map set from storage railway:tasks tasks.t$(task).conflict_map
scoreboard players set #ct_entered rw.sys 0
function railway:internal/tasks/conflict_reload_ready with storage railway:conflict_test checkpoint
execute unless score #ct_entered rw.sys matches 1 run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
