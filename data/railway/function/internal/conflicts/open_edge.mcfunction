$execute unless data storage railway:edge_geometry graphs.g$(graph).edges.e$(edge).segments run return run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
$execute store result score #cm_sc rw.sys run data get storage railway:edge_geometry graphs.g$(graph).edges.e$(edge).segments
execute unless score #cm_sc rw.sys matches 1..32 run return run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
execute store result storage railway:conflicts job.segment_count int 1 run scoreboard players get #cm_sc rw.sys
$data modify storage railway:conflicts job.draft.paths.p$(path).edges append value {edge:$(edge),resource_ids:[],resources:{}}
data modify storage railway:conflicts job.stage set value "segment"
return 1
