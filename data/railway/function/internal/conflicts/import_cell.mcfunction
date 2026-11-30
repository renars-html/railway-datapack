$execute unless data storage railway:conflicts maps.m$(id).resources.r$(resource){id:$(resource)} run return 0
$data modify storage railway:conflict_work import_resources.r$(resource) set value {id:$(resource),junction:0,owner:0,occupied:0,setting:-1,physical_map:$(id)}
$data modify storage railway:conflict_work import_resources.r$(resource).cell set from storage railway:conflicts maps.m$(id).resources.r$(resource)
return 1
