$execute unless data storage railway:state trains.t$(train) run return 0
$execute if data storage railway:state trains.t$(train){state:"retired"} run return 0
return run function railway:internal/authority/register_client with storage railway:authority_work ctx
