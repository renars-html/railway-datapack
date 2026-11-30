$data modify storage railway:fleet_work at set from storage railway:authority networks.n$(network).layout.intervals[$(index)]
$data modify storage railway:fleet_work at.task set value $(task)
$data modify storage railway:fleet_work at.network set value $(network)
$data modify storage railway:fleet_work at.peer set value $(peer)
function railway:internal/tasks/fleet_boundary_match with storage railway:fleet_work at
