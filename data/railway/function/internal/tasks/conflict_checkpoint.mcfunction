scoreboard players set #ct_entered rw.sys 1
$execute if data storage railway:conflicts maps.m$(map){state:"failed"} run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
$execute if data storage railway:conflicts maps.m$(map){state:"cancelled"} run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
$execute store result score #ct_processed rw.sys run data get storage railway:conflicts maps.m$(map).processed
execute unless score #ct_processed rw.sys matches 1.. run return 1
$execute store result storage railway:tasks tasks.t$(task).conflict_processed int 1 run scoreboard players get #ct_processed rw.sys
$execute store result storage railway:tasks tasks.t$(task).conflict_epoch int 1 run scoreboard players get #epoch rw.sys
$execute if data storage railway:conflicts maps.m$(map){state:"compiling"} run data modify storage railway:tasks tasks.t$(task).report.reload_mode set value "compiling"
$execute if data storage railway:conflicts maps.m$(map){state:"ready"} run data modify storage railway:tasks tasks.t$(task).report.reload_mode set value "ready_cache"
function railway:internal/tasks/next with storage railway:task_work ctx
reload
