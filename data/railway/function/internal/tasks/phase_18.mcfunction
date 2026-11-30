scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "physical_boundary_stop"
execute unless score @s rw.authwait matches 1 run return 1
$execute store result score #pt_stop rw.sys run data get storage railway:tasks tasks.t$(task).physical_stop
execute unless score @s rw.pos = #pt_stop rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute unless score @s rw.vel matches 0 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute unless score @s rw.run matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "physical_boundary_stop_exact"
execute store result score #pt_ok rw.sys run function railway:internal/physical/ready
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "physical_consist_ownership"
$execute store result storage railway:tasks tasks.t$(task).physical_epoch int 1 run scoreboard players get #epoch rw.sys
function railway:internal/tasks/next with storage railway:task_work ctx
reload
