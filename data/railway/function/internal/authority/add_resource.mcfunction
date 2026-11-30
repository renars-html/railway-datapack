$execute unless data storage railway:authority networks.n$(network){state:"draft"} run return 0
$execute if data storage railway:authority networks.n$(network).resources.r$(resource) run return 0
$data modify storage railway:authority networks.n$(network).resources.r$(resource) set value {id:$(resource),junction:$(junction),owner:0,occupied:0,setting:-1}
$data modify storage railway:authority networks.n$(network).resource_ids append value $(resource)
data modify storage railway:api result set value {ok:1b}
return 1
