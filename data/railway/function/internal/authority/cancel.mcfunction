$execute unless data storage railway:authority networks.n$(network).clients.c$(train){state:"queued"} run return 0
function railway:internal/authority/idle with storage railway:authority_work ctx
data modify storage railway:api result set value {ok:1b}
return 1
