execute unless data storage railway:tasks fleet_pool{ready:1b,count:20} run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
data modify storage railway:fleet_work ctx.peer set from storage railway:tasks fleet_pool.train
function railway:internal/tasks/fleet_reuse_prepare with storage railway:fleet_work ctx
