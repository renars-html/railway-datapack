$execute unless data storage railway:tasks tasks.t$(task){conflict_created:1b} run return 1
$data modify storage railway:conflict_work cleanup.id set from storage railway:tasks tasks.t$(task).conflict_map
function railway:internal/conflicts/cancel with storage railway:conflict_work cleanup
return 1
