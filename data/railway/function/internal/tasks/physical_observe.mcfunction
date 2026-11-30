$execute if data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(train),occupied:1} run data modify storage railway:tasks tasks.t$(task).physical_entered set value 1b
$execute unless data storage railway:tasks tasks.t$(task){physical_entered:1b} run return 1
$execute unless data storage railway:authority networks.n$(network).resources.r$(resource){owner:0,occupied:0} run return 1
$data modify storage railway:tasks tasks.t$(task).report.checks append value "physical_tail_clear_release"
$execute unless data storage railway:authority networks.n$(network).clients.c$(train).last_extension{state:"granted"} run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "physical_rolling_handover"
function railway:internal/movement/control_stop with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
