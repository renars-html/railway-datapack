scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "emergency_stop"
execute unless score @s rw.vel matches 0 run return run function railway:internal/tasks/hold_fail with storage railway:task_work ctx
execute unless score #stage_ticks rw.sys matches 10.. run return 1
$data modify storage railway:tasks tasks.t$(task).report.checks append value "emergency_override_and_stop"
scoreboard players set @s rw.signal 0
function railway:internal/tasks/check_consist with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return run function railway:internal/tasks/finish with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "membership_cargo_server_positions"
function railway:internal/tasks/authority_init with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
