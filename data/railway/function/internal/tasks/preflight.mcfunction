execute store result score #task_ready rw.sys run function railway:internal/recovery/controller_ready with storage railway:task_work ctx
execute unless score #task_ready rw.sys matches 1 run return 0
$execute unless data storage railway:routes routes.r$(original){state:"ready",geometry:$(geometry)} run return 0
$execute store result score #task_speed rw.sys run data get storage railway:routes routes.r$(original).cruise
execute unless score #task_speed rw.sys matches 3000.. run return 0
# Do not disturb pre-existing traffic obstacles or stale ownership.
function railway:internal/traffic/ensure_path with storage railway:task_work ctx
$data modify storage railway:task_work traffic_snapshot set from storage railway:traffic paths.p$(geometry).blocks
scoreboard players set #task_preflight rw.sys 1
scoreboard players set #tr_i rw.sys 0
function railway:internal/tasks/preflight_blocks with storage railway:task_work ctx
return run scoreboard players get #task_preflight rw.sys
