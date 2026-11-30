data remove storage railway:conflicts job.previous
data remove storage railway:conflicts job.first_point
$execute store result score #cm_ec rw.sys run data get storage railway:graph paths.p$(path).edges
execute unless score #cm_ec rw.sys matches 1..16 run return 0
$execute store result storage railway:conflicts job.edge_count int 1 run data get storage railway:graph paths.p$(path).edges
$data modify storage railway:conflicts job.draft.paths.p$(path) set value {path:$(path),resource_ids:[],resources:{},edges:[]}
$data modify storage railway:conflicts job.draft.paths.p$(path).length set from storage railway:geometry paths.p$(path).metadata.fine_length
return 1
