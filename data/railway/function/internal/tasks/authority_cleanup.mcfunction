$execute unless data storage railway:tasks tasks.t$(task).authority_network run return 1
$data modify storage railway:authority_test cleanup set value {task:$(task)}
$data modify storage railway:authority_test cleanup.network set from storage railway:tasks tasks.t$(task).authority_network
function railway:internal/tasks/authority_remove with storage railway:authority_test cleanup
