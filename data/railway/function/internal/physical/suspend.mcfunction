$execute unless entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id),rw.auth=1..}] run return 0
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] run function railway:internal/physical/suspend_controller
data modify storage railway:api result set value {ok:1b}
return 1
