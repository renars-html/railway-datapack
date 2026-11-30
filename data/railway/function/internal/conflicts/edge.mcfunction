scoreboard players set #cm_entered rw.sys 1
execute store result score #cm_ei rw.sys run data get storage railway:conflicts job.edge_index
execute store result score #cm_ec rw.sys run data get storage railway:conflicts job.edge_count
execute if score #cm_ei rw.sys >= #cm_ec rw.sys run return run function railway:internal/conflicts/next_path
$data modify storage railway:conflicts job.edge set from storage railway:graph paths.p$(path).edges[$(edge_index)]
data modify storage railway:conflicts job.segment_index set value 0
execute store result score #cm_open_ok rw.sys run function railway:internal/conflicts/open_edge with storage railway:conflicts job
execute if data storage railway:conflicts active_job unless score #cm_open_ok rw.sys matches 1 run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
