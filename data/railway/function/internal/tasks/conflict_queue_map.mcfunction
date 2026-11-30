scoreboard players set #ct_entered rw.sys 1
$execute if data storage railway:geometry paths.p$(path){state:"failed"} run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
$execute unless data storage railway:geometry paths.p$(path){state:"ready"} run return 1
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_alternate_geometry_ready"
# The fixture adapter remembers the generated alternate without changing any rail blocks.
data modify storage railway:conflict_test remember set from storage railway:conflict_test ctx
$data modify storage railway:conflict_test remember.alternate set value $(path)
function railway:internal/tasks/conflict_remember with storage railway:conflict_test remember
$data modify storage railway:conflict_test compile set value {first:$(first),second:$(path),tile:12}
execute store result score #ct_ok rw.sys run function railway:api/conflict/compile with storage railway:conflict_test compile
execute unless score #ct_ok rw.sys matches 1 run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).conflict_map set from storage railway:api result.map
$data modify storage railway:tasks tasks.t$(task).report.map set from storage railway:api result.map
$data modify storage railway:tasks tasks.t$(task).conflict_created set from storage railway:api result.created
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_compile_accepted"
function railway:internal/tasks/next with storage railway:task_work ctx
