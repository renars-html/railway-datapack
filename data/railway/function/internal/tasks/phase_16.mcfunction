scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "authority_prepare"
execute unless score @s rw.vel matches 0 run return 1
function railway:internal/tasks/authority_init with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.stage set value 14
$data modify storage railway:tasks tasks.t$(task).stage_ticks set value 0
