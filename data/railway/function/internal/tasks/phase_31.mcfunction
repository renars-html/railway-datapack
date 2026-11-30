scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "bound_ordered_next_station"
execute unless score @s rw.station matches 2 run return 1
function railway:internal/tasks/check_arrival with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
$execute store result score #arrival_index rw.sys run data get storage railway:tasks tasks.t$(task).bound_index
scoreboard players add #arrival_index rw.sys 1
execute store result storage railway:task_work ctx.route int 1 run scoreboard players get @s rw.route
function railway:internal/tasks/check_order with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "bound_service_ordered_next_station"
function railway:internal/tasks/check_consist with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
$execute store result score #pt_checks rw.sys run data get storage railway:tasks tasks.t$(task).report.checks
$execute store result score #pt_expected rw.sys run data get storage railway:tasks tasks.t$(task).report.expected_checks
execute unless score #pt_checks rw.sys = #pt_expected rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.phase set value "complete"
$data modify storage railway:tasks tasks.t$(task).report.state set value "passed"
function railway:internal/tasks/finish with storage railway:task_work ctx
