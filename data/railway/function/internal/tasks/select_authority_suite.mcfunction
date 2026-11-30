$data modify storage railway:tasks tasks.t$(task).report.scope set value "authority"
$data modify storage railway:tasks tasks.t$(task).report.expected_checks set value 26
$data modify storage railway:tasks tasks.t$(task).report.stage set value 16
$data modify storage railway:tasks tasks.t$(task).report.phase set value "authority_prepare"
$data modify storage railway:tasks tasks.t$(task).report.expected_reloads set value 2
return 1
