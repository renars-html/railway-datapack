$execute unless data storage railway:conflicts maps.m$(id).resource_ids[$(index)] run return 0
$data modify storage railway:conflict_work import_cell.resource set from storage railway:conflicts maps.m$(id).resource_ids[$(index)]
$data modify storage railway:conflict_work import_cell.id set value $(id)
return run function railway:internal/conflicts/import_cell with storage railway:conflict_work import_cell
