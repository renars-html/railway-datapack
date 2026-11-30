$execute store result score #at_checks rw.sys run data get storage railway:tasks tasks.t$(task).report.checks
$execute store result score #at_expected rw.sys run data get storage railway:tasks tasks.t$(task).report.expected_checks
execute unless score #at_expected rw.sys matches 17 unless score #at_expected rw.sys matches 25 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
execute unless score #at_checks rw.sys = #at_expected rw.sys run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
$execute unless data storage railway:tasks tasks.t$(task).report{state:"failed"} run data modify storage railway:tasks tasks.t$(task).report.state set value "passed"
$execute unless data storage railway:tasks tasks.t$(task).report{state:"failed"} run data modify storage railway:tasks tasks.t$(task).report.phase set value "complete"
function railway:internal/tasks/finish with storage railway:task_work ctx
