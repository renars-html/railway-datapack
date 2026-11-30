$data modify storage railway:conflicts maps.m$(id).state set value "failed"
$data modify storage railway:conflicts maps.m$(id).error set from storage railway:conflict_work error
$data modify storage railway:conflicts maps.m$(id).failure set value {}
$execute if data storage railway:conflicts job.stage run data modify storage railway:conflicts maps.m$(id).failure.stage set from storage railway:conflicts job.stage
$execute if data storage railway:conflicts job.path_index run data modify storage railway:conflicts maps.m$(id).failure.path_index set from storage railway:conflicts job.path_index
$execute if data storage railway:conflicts job.edge_index run data modify storage railway:conflicts maps.m$(id).failure.edge_index set from storage railway:conflicts job.edge_index
$execute if data storage railway:conflicts job.segment_index run data modify storage railway:conflicts maps.m$(id).failure.segment_index set from storage railway:conflicts job.segment_index
$execute if data storage railway:conflicts job.path run data modify storage railway:conflicts maps.m$(id).failure.path set from storage railway:conflicts job.path
$execute if data storage railway:conflicts job.edge run data modify storage railway:conflicts maps.m$(id).failure.edge set from storage railway:conflicts job.edge
$execute if data storage railway:conflicts job.resources run data modify storage railway:conflicts maps.m$(id).failure.resources set from storage railway:conflicts job.resources
$execute if data storage railway:conflicts job.processed run data modify storage railway:conflicts maps.m$(id).failure.processed set from storage railway:conflicts job.processed
$execute if data storage railway:conflicts job.box run data modify storage railway:conflicts maps.m$(id).failure.box set from storage railway:conflicts job.box
data remove storage railway:conflicts job
data remove storage railway:conflicts active_job
$tellraw @a [{"text":"[Railway] Conflict map $(id) failed: ","color":"red"},{"type":"nbt","source":"storage","storage":"railway:conflict_work","nbt":"error","interpret":false}]
return 0
