scoreboard players set #au_item_valid rw.sys 0
$execute if data storage railway:authority networks.n$(network).resources.r$(resource){owner:0,occupied:0} run scoreboard players set #au_item_valid rw.sys 1
$execute if score #au_mode rw.sys matches 0 if score #au_replay rw.sys matches 1 if data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(train),occupied:0} run scoreboard players set #au_item_valid rw.sys 1
$execute if score #au_mode rw.sys matches 1 if data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(train),setting:$(setting),occupied:0} run scoreboard players set #au_item_valid rw.sys 1
$execute if score #au_mode rw.sys matches 1 if data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(train),setting:$(setting),occupied:1} run scoreboard players set #au_item_valid rw.sys 1
execute if score #au_item_valid rw.sys matches 0 run scoreboard players set #au_valid rw.sys 0
$execute if score #au_item_valid rw.sys matches 0 run data modify storage railway:authority networks.n$(network).clients.c$(train).blocked_resource set value $(resource)
