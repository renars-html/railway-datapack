$execute unless data storage railway:authority networks.n$(network).origin run return 0
$data modify storage railway:physical_work frozen.offset set from storage railway:authority networks.n$(network).layout.offset
$data modify storage railway:physical_work frozen.path set from storage railway:authority networks.n$(network).layout.path
$data modify storage railway:physical_work frozen.x set from storage railway:authority networks.n$(network).origin[0]
$data modify storage railway:physical_work frozen.y set from storage railway:authority networks.n$(network).origin[1]
$data modify storage railway:physical_work frozen.z set from storage railway:authority networks.n$(network).origin[2]
function railway:internal/physical/freeze_prepare with storage railway:physical_work frozen
