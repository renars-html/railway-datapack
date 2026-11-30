$data modify storage railway:physical_work callback set value {network:$(network),train:$(train)}
$data modify storage railway:physical_work callback.resource set from storage railway:authority networks.n$(network).layout.resources[$(index)]
execute store result storage railway:physical_work callback.plan int 1 run scoreboard players get #pa_active rw.sys
function railway:internal/physical/reconcile_resource with storage railway:physical_work callback
