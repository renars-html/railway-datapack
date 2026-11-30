$data modify storage railway:tasks tasks.t$(task).report.state set value "cancelled"
function railway:internal/tasks/finish with storage railway:task_work ctx
