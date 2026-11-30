execute if score #ft_i rw.sys matches 8.. run return 1
execute store result storage railway:fleet_work monitor.index int 1 run scoreboard players get #ft_i rw.sys
function railway:internal/tasks/fleet_check_resource with storage railway:fleet_work monitor
scoreboard players add #ft_i rw.sys 1
return run function railway:internal/tasks/fleet_check_resources with storage railway:fleet_work monitor
