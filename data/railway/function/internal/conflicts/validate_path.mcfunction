$execute unless data storage railway:geometry paths.p$(path){state:"ready"} run return 0
$execute store result score #cm_path_profile rw.sys run data get storage railway:geometry paths.p$(path).metadata.profile
execute unless score #cm_path_profile rw.sys = #base_profile rw.sys run return 0
$execute store result score #cm_path_graph rw.sys run data get storage railway:geometry paths.p$(path).metadata.graph
return run function railway:internal/physical/simple_path with storage railway:physical_work ctx
