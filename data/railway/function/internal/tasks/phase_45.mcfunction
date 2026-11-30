scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "conflict_final_hold"
$execute store result score #ct_held rw.sys run data get storage railway:tasks tasks.t$(task).conflict_held_pos
execute unless score @s rw.pos = #ct_held rw.sys run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
function railway:internal/tasks/check_consist with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_original_held_pose_and_cargo"
$execute store result score #ct_checks rw.sys run data get storage railway:tasks tasks.t$(task).report.checks
execute unless score #ct_checks rw.sys matches 12 run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.state set value "passed"
$data modify storage railway:tasks tasks.t$(task).report.phase set value "complete"
function railway:internal/tasks/finish with storage railway:task_work ctx
