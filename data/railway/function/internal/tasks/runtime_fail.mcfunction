$data modify storage railway:tasks tasks.t$(task).report.error set value "Train runtime entered a faulted hold; inspect traffic, members and geometry readiness."
$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
