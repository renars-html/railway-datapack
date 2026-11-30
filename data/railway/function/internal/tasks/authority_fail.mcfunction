$data modify storage railway:tasks tasks.t$(task).report.error set value "Authority scenario assertion failed; inspect authority_case."
$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
$data modify storage railway:tasks tasks.t$(task).report.authority_case set from storage railway:tasks tasks.t$(task).authority_case
