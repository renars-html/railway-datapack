scoreboard players set #ct_entered rw.sys 1
$execute if data storage railway:conflicts maps.m$(map){state:"failed"} run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
$execute if data storage railway:conflicts maps.m$(map){state:"cancelled"} run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
$execute store result score #ct_now rw.sys run data get storage railway:conflicts maps.m$(map).processed
$execute store result score #ct_saved rw.sys run data get storage railway:tasks tasks.t$(task).conflict_processed
execute if score #ct_now rw.sys < #ct_saved rw.sys run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
$execute unless data storage railway:conflicts maps.m$(map){state:"ready"} run return 1
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_reload_retains_progress"
function railway:internal/tasks/reload_verified with storage railway:task_work ctx
$data modify storage railway:conflict_test inspect set value {task:$(task),map:$(map)}
data modify storage railway:conflict_test inspect.first set from storage railway:tasks active.geometry
$data modify storage railway:conflict_test inspect.second set from storage railway:tasks tasks.t$(task).alternate_path
execute store result score #ct_ok rw.sys run function railway:internal/tasks/conflict_inspect with storage railway:conflict_test inspect
execute unless score #ct_ok rw.sys matches 1 run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
