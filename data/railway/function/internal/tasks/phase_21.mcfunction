scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "physical_tail_clear"
$data modify storage railway:physical_test observe set value {task:$(task),train:$(id)}
$data modify storage railway:physical_test observe.network set from storage railway:tasks tasks.t$(task).authority_network
$data modify storage railway:physical_test observe.resource set from storage railway:tasks tasks.t$(task).physical_resource
function railway:internal/tasks/physical_observe with storage railway:physical_test observe
