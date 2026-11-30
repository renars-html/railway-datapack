$execute unless entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id),rw.auth=1..}] run return 0
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 run return 0
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] store result score #pa_ready rw.sys run function railway:internal/physical/resume_controller
execute unless score #pa_ready rw.sys matches 1 run return 0
data modify storage railway:api result set value {ok:1b}
return 1
