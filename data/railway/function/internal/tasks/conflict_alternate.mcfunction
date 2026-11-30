$data modify storage railway:conflicts fixtures.g$(graph)_v$(profile).p$(current_mode) set value $(path)
data remove storage railway:conflict_test cached
$execute if data storage railway:conflicts fixtures.g$(graph)_v$(profile).p$(mode) run data modify storage railway:conflict_test cached.path set from storage railway:conflicts fixtures.g$(graph)_v$(profile).p$(mode)
execute if data storage railway:conflict_test cached store result score #ct_cached rw.sys run function railway:internal/tasks/conflict_alt_cached with storage railway:conflict_test cached
execute if data storage railway:conflict_test cached if score #ct_cached rw.sys matches 1 run return 1
$data modify storage railway:conflict_test path_request set value {graph:$(graph),from:1,to:1,via:[3]}
execute if score #ct_alt_mode rw.sys matches 1 run data modify storage railway:conflict_test path_request.via set value [4,3]
execute store result score #ct_ok rw.sys run function railway:api/path/create with storage railway:conflict_test path_request
execute unless score #ct_ok rw.sys matches 1 run return 0
$data modify storage railway:tasks tasks.t$(task).alternate_path set from storage railway:api result.path
$data modify storage railway:tasks tasks.t$(task).report.alternate_path set from storage railway:api result.path
return 1
