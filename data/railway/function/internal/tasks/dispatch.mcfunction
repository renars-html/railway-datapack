$execute unless entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] run return run function railway:internal/tasks/unavailable with storage railway:task_work ctx
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] at @s run function railway:internal/tasks/step with storage railway:task_work ctx
