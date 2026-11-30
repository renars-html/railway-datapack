$execute unless data storage railway:conflicts job.draft.cells.x$(x)y$(y)z$(z) run function railway:internal/conflicts/new_cell with storage railway:conflicts job.box
execute unless data storage railway:conflicts active_job run return 0
$data modify storage railway:conflict_work touch.resource set from storage railway:conflicts job.draft.cells.x$(x)y$(y)z$(z)
data modify storage railway:conflict_work touch.path set from storage railway:conflicts job.path
data modify storage railway:conflict_work touch.edge_index set from storage railway:conflicts job.edge_index
function railway:internal/conflicts/link_cell with storage railway:conflict_work touch
