$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
$data modify storage railway:tasks tasks.t$(task).report.error set value "Two-train assertion failed; inspect phase, peer and retained ownership."
$data modify storage railway:tasks tasks.t$(task).report.last_api_error set from storage railway:api result.error
$execute if data storage railway:deploy status run data modify storage railway:tasks tasks.t$(task).report.deployment set from storage railway:deploy status
return 0
