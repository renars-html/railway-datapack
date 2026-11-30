scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "physical_manual_hold"
execute unless score @s rw.vel matches 0 run return 1
execute store result score #pt_ok rw.sys run function railway:internal/physical/ready
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$execute store result storage railway:tasks tasks.t$(task).physical_held_pos int 1 run scoreboard players get @s rw.pos
function railway:internal/tasks/next with storage railway:task_work ctx
