scoreboard players add #dp_group rw.sys 1
$execute unless score @s rw.auth matches $(network) run scoreboard players set #dp_bad rw.sys 1
execute unless score @s rw.geom = #dp_geometry rw.sys run scoreboard players set #dp_bad rw.sys 1
$execute unless data storage railway:state trains.t$(id).controller run scoreboard players set #dp_bad rw.sys 1
$data modify storage railway:deploy peer_origin set from storage railway:authority networks.n$(network).origin
execute store success score #dp_changed rw.sys run data modify storage railway:deploy peer_origin set from entity @s Pos
execute unless score #dp_changed rw.sys matches 0 run scoreboard players set #dp_bad rw.sys 1
