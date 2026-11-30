execute store result score #au_known rw.sys run function railway:internal/authority/client_known with storage railway:authority_work ctx
execute unless score #au_known rw.sys matches 1 run return 0
$data modify storage railway:scratch ctx set value {id:$(train)}
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 run return 0
scoreboard players set #au_ready rw.sys 0
$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(train)}] store result score #au_ready rw.sys run function railway:internal/recovery/controller_ready with storage railway:scratch ctx
execute unless score #au_ready rw.sys matches 1 run return 0
return run function railway:internal/authority/resume with storage railway:authority_work ctx
