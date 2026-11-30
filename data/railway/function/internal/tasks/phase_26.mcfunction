scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "bound_first_station"
execute unless score @s rw.station matches 2 run return 1
function railway:internal/tasks/check_arrival with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
execute store result score #pt_ok rw.sys run function railway:internal/physical/ready
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "bound_station_exact_with_authority"
scoreboard players set @s rw.signal 1
$execute store result storage railway:tasks tasks.t$(task).bound_epoch int 1 run scoreboard players get #epoch rw.sys
$execute store result storage railway:tasks tasks.t$(task).bound_pos int 1 run scoreboard players get @s rw.pos
$execute store result storage railway:tasks tasks.t$(task).bound_index int 1 run scoreboard players get @s rw.stopidx
$execute store result storage railway:tasks tasks.t$(task).bound_wait int 1 run scoreboard players get @s rw.wait
function railway:internal/tasks/next with storage railway:task_work ctx
reload
