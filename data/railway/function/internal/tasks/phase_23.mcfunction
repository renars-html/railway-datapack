scoreboard players set #phase_entered rw.sys 1
execute unless score #stage_ticks rw.sys matches 20.. run return 1
$execute store result score #pt_held rw.sys run data get storage railway:tasks tasks.t$(task).physical_held_pos
execute unless score @s rw.pos = #pt_held rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
function railway:internal/tasks/check_consist with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "physical_manual_hold_and_cargo"
$execute store result score #pt_checks rw.sys run data get storage railway:tasks tasks.t$(task).report.checks
$execute store result score #pt_expected rw.sys run data get storage railway:tasks tasks.t$(task).report.expected_checks
execute unless score #pt_checks rw.sys = #pt_expected rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.phase set value "complete"
$data modify storage railway:tasks tasks.t$(task).report.state set value "passed"
function railway:internal/tasks/finish with storage railway:task_work ctx
