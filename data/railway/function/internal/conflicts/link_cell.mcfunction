$execute unless data storage railway:conflicts job.draft.paths.p$(path).resources.r$(resource) run data modify storage railway:conflicts job.draft.paths.p$(path).resource_ids append value $(resource)
$data modify storage railway:conflicts job.draft.paths.p$(path).resources.r$(resource) set value 1b
$data modify storage railway:conflicts job.draft.resources.r$(resource).paths.p$(path) set value 1b
# Copy indexed edge to a named compound; indexed NBT compound filters are invalid.
$data modify storage railway:conflict_work current_edge set from storage railway:conflicts job.draft.paths.p$(path).edges[$(edge_index)]
$execute unless data storage railway:conflict_work current_edge.resources.r$(resource) run data modify storage railway:conflict_work current_edge.resource_ids append value $(resource)
$data modify storage railway:conflict_work current_edge.resources.r$(resource) set value 1b
$data modify storage railway:conflicts job.draft.paths.p$(path).edges[$(edge_index)] set from storage railway:conflict_work current_edge
