scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "first_station"
execute unless score @s rw.station matches 2 run return 1
function railway:internal/tasks/check_arrival with storage railway:task_work ctx
$execute store result storage railway:tasks tasks.t$(task).first_index int 1 run scoreboard players get @s rw.stopidx
function railway:internal/tasks/next with storage railway:task_work ctx
