$execute unless data storage railway:conflict_work query_raw{id:$(id)} run return 0
return run function railway:internal/conflicts/cancel with storage railway:conflict_work query
