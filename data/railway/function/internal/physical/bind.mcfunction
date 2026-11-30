$execute unless data storage railway:physical_work request{network:$(network)} run return 0
$execute unless entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id),rw.vel=0,rw.run=0,rw.route=0,rw.auth=0}] run return 0
scoreboard players set #pa_controllers rw.sys 0
execute as @e[type=minecraft:marker,tag=railway.active] run scoreboard players add #pa_controllers rw.sys 1
execute unless score #pa_controllers rw.sys matches 1 run return 0
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 run return 0
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(id)}] store result score #pa_bound rw.sys run function railway:internal/physical/bind_controller with storage railway:scratch ctx
execute unless score #pa_bound rw.sys matches 1 run return 0
data modify storage railway:api result set value {ok:1b}
return 1
