$data modify storage railway:physical_work interval set from storage railway:authority networks.n$(network).layout.intervals[$(index)]
$data modify storage railway:physical_work interval.network set value $(network)
$data modify storage railway:physical_work interval.train set value $(train)
function railway:internal/physical/scan_resource with storage railway:physical_work interval
