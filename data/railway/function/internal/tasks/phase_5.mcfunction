scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "reload_departure"
execute unless score @s rw.vel matches 1.. run return 1
$data modify storage railway:tasks tasks.t$(task).report.checks append value "automatic_departure_after_reload"
function railway:internal/movement/control_stop with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
