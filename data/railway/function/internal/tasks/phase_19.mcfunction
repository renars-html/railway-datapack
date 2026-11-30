scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "physical_reload_wait"
$execute store result score #pt_epoch rw.sys run data get storage railway:tasks tasks.t$(task).physical_epoch
execute if score #pt_epoch rw.sys = #epoch rw.sys run return 1
$execute store result score #pt_stop rw.sys run data get storage railway:tasks tasks.t$(task).physical_stop
execute unless score @s rw.pos = #pt_stop rw.sys run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute unless score @s rw.run matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute unless score @s rw.authwait matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "physical_hold_reload_persisted"
function railway:internal/tasks/reload_verified with storage railway:task_work ctx
$data modify storage railway:physical_test peer_clear set value {task:$(task)}
$data modify storage railway:physical_test peer_clear.network set from storage railway:tasks tasks.t$(task).authority_network
$data modify storage railway:physical_test peer_clear.train set from storage railway:tasks tasks.t$(task).physical_peer
$data modify storage railway:physical_test peer_clear.resource set from storage railway:tasks tasks.t$(task).physical_resource
function railway:internal/tasks/physical_release_peer with storage railway:physical_test peer_clear
function railway:internal/tasks/next with storage railway:task_work ctx
