scoreboard players set #ft_entered rw.sys 1
$execute unless entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(peer),rw.vel=1..,rw.run=1}] run return 1
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_leader_clear_restarts_follower"
$data modify storage railway:tasks tasks.t$(task).fleet.primary_distance set value 0
$data modify storage railway:tasks tasks.t$(task).fleet.peer_distance set value 0
function railway:internal/tasks/next with storage railway:task_work ctx
