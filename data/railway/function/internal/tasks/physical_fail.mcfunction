$data modify storage railway:tasks tasks.t$(task).report.error set value "Physical authority assertion failed; inspect phase and recorded positions."
$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
$data modify storage railway:tasks tasks.t$(task).report.last_api_error set from storage railway:api result.error
