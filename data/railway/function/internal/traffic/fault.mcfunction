scoreboard players set #valid rw.sys 0
scoreboard players set @s rw.run 0
scoreboard players set @s rw.vel 0
scoreboard players set @s rw.auto 0
$execute unless data storage railway:state trains.t$(id){state:"faulted"} run tellraw @a[distance=..64] {"text":"[Railway] Traffic hard hold: occupied section conflicts with this train or is inside its braking distance. Clear the obstacle and use normal start after checking readiness.","color":"red"}
$data modify storage railway:state trains.t$(id).state set value "faulted"
$data modify storage railway:state trains.t$(id).last_fault set value "unsafe_traffic_occupancy"
