scoreboard players set #ct_entered rw.sys 1
$execute if data storage railway:graph paths.p$(path){state:"failed"} run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
$execute unless data storage railway:graph paths.p$(path){state:"ready"} run return 1
execute store result score #ct_ok rw.sys run function railway:api/path/compile_geometry with storage railway:conflict_test wait
execute unless score #ct_ok rw.sys matches 1 run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
