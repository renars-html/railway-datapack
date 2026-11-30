execute store result score #cm_rc rw.sys run data get storage railway:conflicts job.resources
execute unless score #cm_rc rw.sys matches 1..64 run return run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
scoreboard players set #cm_check_i rw.sys 0
scoreboard players set #cm_check_ok rw.sys 1
execute store result score #cm_checked rw.sys run function railway:internal/conflicts/check_cells with storage railway:conflicts job
execute unless score #cm_checked rw.sys matches 1 run return run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
execute unless score #cm_check_ok rw.sys matches 1 run return run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
$data modify storage railway:conflict_work check_path set value {path:$(first)}
execute store result score #cm_check_ok rw.sys run function railway:internal/conflicts/check_links with storage railway:conflict_work check_path
execute unless score #cm_check_ok rw.sys matches 1 run return run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
$data modify storage railway:conflict_work check_path set value {path:$(second)}
execute store result score #cm_check_ok rw.sys run function railway:internal/conflicts/check_links with storage railway:conflict_work check_path
execute unless score #cm_check_ok rw.sys matches 1 run return run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
$data modify storage railway:conflicts maps.m$(id).cells set from storage railway:conflicts job.draft.cells
$data modify storage railway:conflicts maps.m$(id).resources set from storage railway:conflicts job.draft.resources
$data modify storage railway:conflicts maps.m$(id).resource_ids set from storage railway:conflicts job.draft.resource_ids
$data modify storage railway:conflicts maps.m$(id).paths set from storage railway:conflicts job.draft.paths
$data modify storage railway:conflicts maps.m$(id).resource_count set from storage railway:conflicts job.resources
$data modify storage railway:conflicts maps.m$(id).state set value "ready"
$data modify storage railway:conflicts cache.p$(first)_p$(second)_t$(tile) set value $(id)
data remove storage railway:conflicts job
data remove storage railway:conflicts active_job
$tellraw @a {"text":"[Railway] Physical conflict map $(id) ready. Spatial IDs are shared across its paths; mixed-route movement is not enabled yet.","color":"aqua"}
return 1
