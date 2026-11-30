scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "physical_auto_resume"
execute unless score @s rw.vel matches 1.. run return 1
execute unless score @s rw.run matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "physical_clear_auto_resumes"
$data modify storage railway:tasks tasks.t$(task).physical_entered set value 0b
function railway:internal/tasks/next with storage railway:task_work ctx
