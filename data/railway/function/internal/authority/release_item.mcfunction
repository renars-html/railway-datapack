$execute unless data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(train)} run return 0
$data modify storage railway:authority networks.n$(network).resources.r$(resource).owner set value 0
$data modify storage railway:authority networks.n$(network).resources.r$(resource).setting set value -1
