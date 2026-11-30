scoreboard players set #phase_entered rw.sys 1
$execute store result score #at_checks rw.sys run data get storage railway:tasks tasks.t$(task).report.checks
$execute if data storage railway:tasks tasks.t$(task).report{scope:"full"} run return run function railway:internal/tasks/continue_physical with storage railway:task_work ctx
execute unless score #at_checks rw.sys matches 26 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
$execute unless data storage railway:tasks tasks.t$(task).report{state:"failed"} run data modify storage railway:tasks tasks.t$(task).report.state set value "passed"
$execute unless data storage railway:tasks tasks.t$(task).report{state:"failed"} run data modify storage railway:tasks tasks.t$(task).report.phase set value "complete"
function railway:internal/tasks/finish with storage railway:task_work ctx
