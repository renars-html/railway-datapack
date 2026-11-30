scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "clear_section_resume"
execute unless score @s rw.vel matches 1.. run return 1
$data modify storage railway:tasks tasks.t$(task).report.checks append value "traffic_clear_resumes"
scoreboard players set @s rw.signal 1
function railway:internal/tasks/next with storage railway:task_work ctx
