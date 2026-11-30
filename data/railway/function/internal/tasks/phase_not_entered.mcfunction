$data modify storage railway:tasks tasks.t$(task).report.error set value "Test phase did not start; missing function or rejected macro command syntax."
$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
