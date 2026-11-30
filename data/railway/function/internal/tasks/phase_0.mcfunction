scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "brake_and_prepare"
execute unless score @s rw.vel matches 0 run return 1
$data modify storage railway:route_work copy set value {source:$(original),dwell:200}
execute store result score #task_ready rw.sys run function railway:internal/routes/copy with storage railway:route_work copy
execute unless score #task_ready rw.sys matches 1 run return run function railway:internal/tasks/action_fail with storage railway:task_work ctx
execute store result storage railway:task_work ctx.route int 1 run scoreboard players get #copy_id rw.sys
$execute store result storage railway:tasks tasks.t$(task).test_route int 1 run scoreboard players get #copy_id rw.sys
function railway:internal/tasks/assign_test with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
