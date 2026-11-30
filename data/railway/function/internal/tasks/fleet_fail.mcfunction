$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
$data modify storage railway:tasks tasks.t$(task).report.error set value "Two-train assertion failed; inspect phase, peer and retained ownership."
$data modify storage railway:tasks tasks.t$(task).report.last_api_error set from storage railway:api result.error
return 0
