scoreboard players add #pa_group_count rw.sys 1
$execute unless score @s rw.train matches $(train) unless score @s rw.auth matches $(network) run scoreboard players set #pa_group_bad rw.sys 1
execute unless score @s rw.geom = #pa_geo rw.sys run scoreboard players set #pa_group_bad rw.sys 1
$execute if data storage railway:authority networks.n$(network).origin run data modify storage railway:physical_work peer_origin set from storage railway:authority networks.n$(network).origin
$execute if data storage railway:authority networks.n$(network).origin store success score #pa_peer_moved rw.sys run data modify storage railway:physical_work peer_origin set from entity @s Pos
$execute if data storage railway:authority networks.n$(network).origin unless score #pa_peer_moved rw.sys matches 0 run scoreboard players set #pa_group_bad rw.sys 1
