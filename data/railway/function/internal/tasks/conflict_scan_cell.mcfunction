$data modify storage railway:conflict_test cell set value {map:$(map),first:$(first),second:$(second)}
$data modify storage railway:conflict_test cell.resource set from storage railway:conflicts maps.m$(map).resource_ids[$(index)]
function railway:internal/tasks/conflict_classify with storage railway:conflict_test cell
