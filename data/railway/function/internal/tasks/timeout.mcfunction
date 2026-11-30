$data modify storage railway:tasks tasks.t$(task).report.error set value "Stage timeout; inspect stage/ticks. No automatic retry."
$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
function railway:internal/tasks/finish with storage railway:task_work ctx
