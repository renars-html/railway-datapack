$data modify storage railway:scratch ctx set value {id:$(id)}
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 run return 0
execute store result score #ft_ready rw.sys run function railway:internal/physical/ready
execute unless score #ft_ready rw.sys matches 1 run return 0
scoreboard players set #ft_i rw.sys 0
scoreboard players set #ft_occupancy rw.sys 1
function railway:internal/tasks/fleet_check_resources with storage railway:fleet_work monitor
return run scoreboard players get #ft_occupancy rw.sys
