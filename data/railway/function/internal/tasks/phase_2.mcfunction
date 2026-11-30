scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "first_departure"
execute unless score @s rw.station matches 0..1 run return 1
execute unless score @s rw.vel matches 1.. run return 1
function railway:internal/tasks/next with storage railway:task_work ctx
