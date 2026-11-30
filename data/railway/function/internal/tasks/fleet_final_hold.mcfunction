scoreboard players set #ft_entered rw.sys 1
$execute store result score #ft_pos rw.sys run data get storage railway:tasks tasks.t$(task).fleet.peer_pos
scoreboard players set #ft_peer_hold rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(peer),rw.vel=0,rw.run=0}] if score @s rw.pos = #ft_pos rw.sys run scoreboard players set #ft_peer_hold rw.sys 1
execute unless score #ft_peer_hold rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_independent_normal_holds"
function railway:internal/tasks/check_consist with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_original_uuid_pose_cargo_preserved"
# Check count before cleanup; cleanup can still turn a pass into a retained failure.
$execute store result score #ft_checks rw.sys run data get storage railway:tasks tasks.t$(task).report.checks
execute unless score #ft_checks rw.sys matches 12 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.state set value "passed"
$data modify storage railway:tasks tasks.t$(task).report.phase set value "complete"
function railway:internal/tasks/finish with storage railway:task_work ctx
