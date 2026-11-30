$execute if data storage railway:tasks tasks.t$(task){cancel_requested:1b} run return run function railway:internal/tasks/cancel with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return run function railway:internal/tasks/finish with storage railway:task_work ctx
$data remove storage railway:tasks tasks.t$(task).report.suspension_reason
$data modify storage railway:tasks tasks.t$(task).report.state set value "running"
$execute store result score #test_stage rw.sys run data get storage railway:tasks tasks.t$(task).report.stage
$execute store result score #test_ticks rw.sys run data get storage railway:tasks tasks.t$(task).report.ticks
$execute store result score #stage_ticks rw.sys run data get storage railway:tasks tasks.t$(task).stage_ticks
scoreboard players add #test_ticks rw.sys 1
scoreboard players add #stage_ticks rw.sys 1
$execute store result storage railway:tasks tasks.t$(task).report.ticks int 1 run scoreboard players get #test_ticks rw.sys
$execute store result storage railway:tasks tasks.t$(task).stage_ticks int 1 run scoreboard players get #stage_ticks rw.sys
execute if score #stage_ticks rw.sys matches 2401.. run return run function railway:internal/tasks/timeout with storage railway:task_work ctx
# Recovery owns its gate; the test must not issue a start during reconciliation.
execute if score @s rw.recover matches 1 run return 1
execute store result score #task_members rw.sys run function railway:internal/movement/validate with storage railway:task_work ctx
execute unless score #task_members rw.sys matches 1 run function railway:internal/tasks/membership_fail with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return run function railway:internal/tasks/finish with storage railway:task_work ctx
$execute if data storage railway:state trains.t$(id){state:"faulted"} run function railway:internal/tasks/runtime_fail with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return run function railway:internal/tasks/finish with storage railway:task_work ctx
# Sparse, opt-in assertions avoid adding diagnostic entity reads to normal runtime.
scoreboard players operation #test_mod rw.sys = #test_ticks rw.sys
scoreboard players operation #test_mod rw.sys %= #sixteen rw.sys
execute if score #test_mod rw.sys matches 0 run function railway:internal/tasks/check_consist with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return run function railway:internal/tasks/finish with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task){physical_phase:1b} run function railway:internal/tasks/physical_pump with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task){fleet_phase:1b} run function railway:internal/tasks/fleet_monitor with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return run function railway:internal/tasks/finish with storage railway:task_work ctx
scoreboard players set #phase_entered rw.sys 0
function railway:internal/tasks/phases with storage railway:task_work ctx
execute unless score #phase_entered rw.sys matches 1 run function railway:internal/tasks/phase_not_entered with storage railway:task_work ctx

$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run function railway:internal/tasks/finish with storage railway:task_work ctx
