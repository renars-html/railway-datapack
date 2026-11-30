$execute unless data storage railway:authority networks.n$(network).clients.c$(train).pending{ticket:$(ticket)} run return 0
$data modify storage railway:authority networks.n$(network).clients.c$(train).last_extension set from storage railway:authority networks.n$(network).clients.c$(train).pending
$data modify storage railway:authority networks.n$(network).clients.c$(train).last_extension.state set value "aborted"
$data remove storage railway:authority networks.n$(network).clients.c$(train).pending
