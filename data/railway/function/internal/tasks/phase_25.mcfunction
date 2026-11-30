scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "bound_service_compile"
$data modify storage railway:physical_test service set value {task:$(task),id:$(id)}
$data modify storage railway:physical_test service.route set from storage railway:tasks tasks.t$(task).physical_service
function railway:internal/tasks/physical_service_assign with storage railway:physical_test service
