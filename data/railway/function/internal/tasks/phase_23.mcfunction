scoreboard players set #phase_entered rw.sys 1
execute unless score #stage_ticks rw.sys matches 20.. run return 1
$execute store result score #pt_held rw.sys run data get storage railway:tasks tasks.t$(task).physical_held_pos
execute unless score @s rw.pos = #pt_held rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
function railway:internal/tasks/check_consist with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "physical_manual_hold_and_cargo"
$data modify storage railway:physical_test rear set value {task:$(task),id:$(id)}
$data modify storage railway:physical_test rear.network set from storage railway:tasks tasks.t$(task).authority_network
$data modify storage railway:physical_test rear.peer set from storage railway:tasks tasks.t$(task).physical_peer
$data modify storage railway:physical_test rear.resource set from storage railway:tasks tasks.t$(task).physical_resource
function railway:internal/tasks/physical_check_rear with storage railway:physical_test rear
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
function railway:internal/tasks/next with storage railway:task_work ctx
