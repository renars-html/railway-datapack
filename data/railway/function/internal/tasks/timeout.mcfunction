$data modify storage railway:tasks tasks.t$(task).report.error set value "Stage timeout; inspect stage/ticks. No automatic retry."
$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
$execute store result storage railway:tasks tasks.t$(task).report.last_case_started int 1 run scoreboard players get #at_entered rw.sys
$execute store result storage railway:tasks tasks.t$(task).report.load_epoch int 1 run scoreboard players get #epoch rw.sys
$execute store result storage railway:tasks tasks.t$(task).report.recovering int 1 run scoreboard players get @s rw.recover
function railway:internal/tasks/finish with storage railway:task_work ctx
