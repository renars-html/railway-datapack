$execute unless data storage railway:authority networks.n$(network).clients.c$(train){state:"granted"} run return 0
$execute unless data storage railway:authority networks.n$(network).clients.c$(train).pending{state:"queued"} run return 0
$data modify storage railway:authority networks.n$(network).clients.c$(train).last_extension set from storage railway:authority networks.n$(network).clients.c$(train).pending
$data modify storage railway:authority networks.n$(network).clients.c$(train).last_extension.state set value "cancelled"
$data remove storage railway:authority networks.n$(network).clients.c$(train).pending
$data remove storage railway:authority networks.n$(network).clients.c$(train).blocked_resource
function railway:internal/authority/count_owned with storage railway:authority_work ctx
execute if score #au_owned rw.sys matches 0 run function railway:internal/authority/idle with storage railway:authority_work ctx
return run function railway:internal/authority/client_result with storage railway:authority_work ctx
