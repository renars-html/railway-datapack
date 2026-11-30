$execute if data storage railway:authority networks.n$(network).clients.c$(train).pending{state:"granting"} run return 0
$execute unless data storage railway:authority networks.n$(network).clients.c$(train) run return 0
$execute if data storage railway:authority networks.n$(network).clients.c$(train){state:"granting"} run return 0
$data modify storage railway:authority networks.n$(network).clients.c$(train).state set value "suspended"
data modify storage railway:api result set value {ok:1b}
return 1
