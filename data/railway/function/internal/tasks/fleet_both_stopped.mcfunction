scoreboard players set #ft_entered rw.sys 1
$execute unless entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(peer),rw.vel=0,rw.run=0}] run return 1
$execute store result storage railway:tasks tasks.t$(task).fleet.primary_pos int 1 run scoreboard players get @s rw.pos
function railway:internal/tasks/fleet_snapshot_peer with storage railway:fleet_work stopped
function railway:internal/tasks/next with storage railway:task_work ctx
