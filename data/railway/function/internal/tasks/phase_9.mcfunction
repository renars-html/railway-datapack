scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "signal_braking"
execute unless score @s rw.vel matches 0 run return 1
function railway:internal/movement/control_start with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
