scoreboard players set #repair_empty rw.sys 0
$execute unless data storage railway:state trains.t$(id).controller run return 0
execute unless data entity @s UUID run return 0
$data modify storage railway:repair_work controller_uuid set from storage railway:state trains.t$(id).controller
execute store success score #repair_changed rw.sys run data modify storage railway:repair_work controller_uuid set from entity @s UUID
execute unless score #repair_changed rw.sys matches 0 run return 0
execute unless score @s rw.run matches 0 run return 0
execute unless score @s rw.vel matches 0 run return 0
execute unless score @s rw.authpos matches 0.. run return 0
$execute unless score @s rw.auth matches $(network) run return 0
$execute unless score @s rw.geom matches $(path) run return 0
$data modify storage railway:scratch ctx set value {id:$(id)}
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 run return 0
$execute unless score #expected rw.sys matches $(count) run return 0
$execute unless score @s rw.count matches $(count) run return 0
$execute if data storage railway:repair_work peer{id:$(id)} unless score @s rw.task matches $(task) run return 0
$execute if data storage railway:repair_work primary{id:$(id)} store result storage railway:repair_work primary.pos int 1 run scoreboard players get @s rw.authpos
$execute if score @s rw.task matches $(task) if data storage railway:state trains.t$(id){test_pool:1b} run function railway:internal/tasks/repair_peer_prove with storage railway:repair_work peer
$execute if data storage railway:repair_work peer{id:$(id)} unless score #repair_empty rw.sys matches 1 run return 0
$execute if data storage railway:repair_work primary{id:$(id)} run data modify storage railway:repair_work probe set from storage railway:repair_work primary
$execute if data storage railway:repair_work peer{id:$(id)} run data modify storage railway:repair_work probe set from storage railway:repair_work peer
execute store result score #repair_owned rw.sys run function railway:internal/tasks/repair_probe with storage railway:repair_work probe
return run scoreboard players get #repair_owned rw.sys
