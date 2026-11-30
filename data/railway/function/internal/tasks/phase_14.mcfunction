$data modify storage railway:tasks tasks.t$(task).report.phase set value "authority_backend"
$data modify storage railway:authority_test ctx set value {task:$(task)}
$data modify storage railway:authority_test ctx.network set from storage railway:tasks tasks.t$(task).authority_network
$data modify storage railway:tasks tasks.t$(task).report.authority_case set from storage railway:tasks tasks.t$(task).authority_case
$data modify storage railway:authority_test ctx.case set from storage railway:tasks tasks.t$(task).authority_case
function railway:internal/tasks/authority_case with storage railway:authority_test ctx
