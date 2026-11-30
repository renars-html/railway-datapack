scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "physical_prepare"
execute unless score @s rw.vel matches 0 run return 1
function railway:internal/routes/clear with storage railway:task_work ctx
scoreboard players set #pt_prepared rw.sys 0
function railway:internal/tasks/physical_build with storage railway:task_work ctx
execute unless score #pt_prepared rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
