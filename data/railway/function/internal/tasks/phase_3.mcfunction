scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "second_station"
execute unless score @s rw.station matches 2 run return 1
function railway:internal/tasks/check_arrival with storage railway:task_work ctx
$execute store result score #arrival_index rw.sys run data get storage railway:tasks tasks.t$(task).first_index
scoreboard players add #arrival_index rw.sys 1
execute store result storage railway:task_work ctx.route int 1 run scoreboard players get @s rw.route
function railway:internal/tasks/check_order with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return run function railway:internal/tasks/finish with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "ordered_exact_stops"
$execute store result storage railway:tasks tasks.t$(task).reload_epoch int 1 run scoreboard players get #epoch rw.sys
$execute store result storage railway:tasks tasks.t$(task).reload_pos int 1 run scoreboard players get @s rw.pos
$execute store result storage railway:tasks tasks.t$(task).reload_index int 1 run scoreboard players get @s rw.stopidx
$execute store result storage railway:tasks tasks.t$(task).reload_wait int 1 run scoreboard players get @s rw.wait
function railway:internal/tasks/next with storage railway:task_work ctx
reload
