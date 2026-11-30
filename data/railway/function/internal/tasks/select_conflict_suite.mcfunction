$data modify storage railway:tasks tasks.t$(task).conflict_phase set value 1b
$data modify storage railway:tasks tasks.t$(task).report.scope set value "conflicts"
$data modify storage railway:tasks tasks.t$(task).report.expected_checks set value 12
$data modify storage railway:tasks tasks.t$(task).report.expected_reloads set value 1
$data modify storage railway:tasks tasks.t$(task).report.stage set value 39
$data modify storage railway:tasks tasks.t$(task).report.phase set value "conflict_alternate_path"
return 1
