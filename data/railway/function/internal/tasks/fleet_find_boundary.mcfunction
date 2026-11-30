execute if score #ft_i rw.sys matches 8.. run return 1
execute store result storage railway:fleet_work boundary.index int 1 run scoreboard players get #ft_i rw.sys
function railway:internal/tasks/fleet_boundary_interval with storage railway:fleet_work boundary
scoreboard players add #ft_i rw.sys 1
return run function railway:internal/tasks/fleet_find_boundary
