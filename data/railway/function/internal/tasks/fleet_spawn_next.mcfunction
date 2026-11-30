execute if score #ft_car rw.sys matches 20.. run return 1
execute positioned ~ ~20 ~ summon minecraft:minecart run function railway:internal/tasks/fleet_spawn_cart with storage railway:fleet_work ctx
scoreboard players add #ft_car rw.sys 1
return run function railway:internal/tasks/fleet_spawn_next with storage railway:fleet_work ctx
