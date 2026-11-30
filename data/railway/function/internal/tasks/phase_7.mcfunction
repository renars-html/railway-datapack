scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "occupied_section_stop"
execute unless score @s rw.trwait matches 1 run return 1
execute unless score @s rw.vel matches 0 run return run function railway:internal/tasks/traffic_fail with storage railway:task_work ctx
execute unless score @s rw.run matches 1 run return run function railway:internal/tasks/traffic_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "occupied_section_stop"
function railway:internal/tasks/clear_external with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
