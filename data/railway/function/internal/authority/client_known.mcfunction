$execute if data storage railway:authority networks.n$(network){kind:"test"} run return 1
$execute unless data storage railway:state trains.t$(train) run return 0
$execute if data storage railway:state trains.t$(train){state:"retired"} run return 0
return 1
