$data modify storage railway:fleet_work resource set value {network:$(network),id:$(id)}
$data modify storage railway:fleet_work resource.resource set from storage railway:authority networks.n$(network).layout.resources[$(index)]
function railway:internal/tasks/fleet_check_flag with storage railway:fleet_work resource
