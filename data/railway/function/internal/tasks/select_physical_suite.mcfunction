$data modify storage railway:tasks tasks.t$(task).physical_phase set value 1b
$data modify storage railway:tasks tasks.t$(task).report.scope set value "physical"
$data modify storage railway:tasks tasks.t$(task).report.expected_checks set value 18
$data modify storage railway:tasks tasks.t$(task).report.expected_reloads set value 2
$data modify storage railway:tasks tasks.t$(task).report.stage set value 17
$data modify storage railway:tasks tasks.t$(task).report.phase set value "physical_prepare"
return 1
