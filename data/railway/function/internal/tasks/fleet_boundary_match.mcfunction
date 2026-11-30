$scoreboard players set #ft_at rw.sys $(start)
scoreboard players remove #ft_at rw.sys 8000
scoreboard players operation #ft_at rw.sys %= #pa_length rw.sys
execute if score #ft_at rw.sys matches ..-1 run scoreboard players operation #ft_at rw.sys += #pa_length rw.sys
execute unless score @s rw.pos = #ft_at rw.sys run return 0
$execute unless data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(peer),occupied:1} run return 0
scoreboard players set #ft_boundary rw.sys 1
$data modify storage railway:tasks tasks.t$(task).fleet.witness set value $(resource)
