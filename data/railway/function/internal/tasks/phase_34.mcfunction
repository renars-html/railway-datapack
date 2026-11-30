scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "fleet_reload_wait"
$execute store result score #ft_epoch rw.sys run data get storage railway:tasks tasks.t$(task).fleet.epoch
execute if score #ft_epoch rw.sys = #epoch rw.sys run return 1
$data modify storage railway:fleet_work reload set value {task:$(task),id:$(id)}
$data modify storage railway:fleet_work reload.peer set from storage railway:tasks tasks.t$(task).fleet.peer
scoreboard players set #ft_entered rw.sys 0
function railway:internal/tasks/fleet_reload_check with storage railway:fleet_work reload
execute unless score #ft_entered rw.sys matches 1 run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
