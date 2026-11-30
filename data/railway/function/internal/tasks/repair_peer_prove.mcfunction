scoreboard players set #repair_empty rw.sys 0
$execute unless data storage railway:tasks tasks.t$(task).fleet.membership run return 0
$data modify storage railway:repair_work expected_members set from storage railway:tasks tasks.t$(task).fleet.membership
$execute store success score #repair_changed rw.sys run data modify storage railway:repair_work expected_members set from storage railway:state trains.t$(id).carts
execute unless score #repair_changed rw.sys matches 0 run return 0
scoreboard players set #ft_empty rw.sys 1
scoreboard players set #ft_empty_count rw.sys 0
data modify storage railway:fleet_work peer_cleanup set from storage railway:repair_work peer
$execute as @e[tag=railway.cart,scores={rw.train=$(id)}] run function railway:internal/tasks/fleet_empty_cart with storage railway:fleet_work peer_cleanup
execute unless score #ft_empty rw.sys matches 1 run return 0
execute unless score #ft_empty_count rw.sys matches 20 run return 0
scoreboard players set #repair_section rw.sys -1
$execute store result score #repair_section rw.sys run data get storage railway:state trains.t$(id).deployment.section
execute unless score #repair_section rw.sys matches 0..7 run return 0
scoreboard players operation #repair_pos rw.sys = #repair_section rw.sys
scoreboard players operation #repair_pos rw.sys *= #pa_length rw.sys
scoreboard players operation #repair_pos rw.sys /= #eight rw.sys
scoreboard players operation #repair_half rw.sys = #pa_length rw.sys
scoreboard players operation #repair_half rw.sys /= #sixteen rw.sys
scoreboard players operation #repair_pos rw.sys += #repair_half rw.sys
execute store result storage railway:repair_work peer.pos int 1 run scoreboard players get #repair_pos rw.sys
scoreboard players set #repair_empty rw.sys 1
return 1
