scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "bound_service_departure"
execute unless score @s rw.vel matches 1.. run return 1
$data modify storage railway:tasks tasks.t$(task).report.checks append value "bound_service_resumes_after_holds"
function railway:internal/tasks/next with storage railway:task_work ctx
