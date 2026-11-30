$data modify storage railway:tasks tasks.t$(task).report.error set value "Reload did not preserve dwell, cursor, position and running intent."
$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
