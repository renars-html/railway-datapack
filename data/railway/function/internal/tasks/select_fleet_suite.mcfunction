$data modify storage railway:tasks tasks.t$(task).physical_phase set value 1b
$data modify storage railway:tasks tasks.t$(task).fleet_phase set value 1b
$data modify storage railway:tasks tasks.t$(task).fleet set value {primary_distance:0,peer_distance:0,transfer:0b,monitor_ready:0b}
$data modify storage railway:tasks tasks.t$(task).report.scope set value "fleet"
$data modify storage railway:tasks tasks.t$(task).report.expected_checks set value 12
$data modify storage railway:tasks tasks.t$(task).report.expected_reloads set value 1
$data modify storage railway:tasks tasks.t$(task).report.stage set value 32
$data modify storage railway:tasks tasks.t$(task).report.phase set value "fleet_prepare"
return 1
