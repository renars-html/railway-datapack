$data modify storage railway:tasks tasks.t$(task).report.error set value "Authority case did not start; a function is missing or its macro command syntax was rejected."
$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
$data modify storage railway:tasks tasks.t$(task).report.authority_case set from storage railway:tasks tasks.t$(task).authority_case
$data modify storage railway:tasks tasks.t$(task).report.case_started set value 0b
