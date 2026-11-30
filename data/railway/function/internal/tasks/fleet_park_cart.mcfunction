scoreboard players operation #ft_park_x rw.sys = @s rw.car
scoreboard players operation #ft_park_x rw.sys %= #eight rw.sys
scoreboard players operation #ft_park_x rw.sys *= #two rw.sys
scoreboard players operation #ft_park_z rw.sys = @s rw.car
scoreboard players operation #ft_park_z rw.sys /= #eight rw.sys
scoreboard players operation #ft_park_z rw.sys *= #two rw.sys
execute store result storage railway:fleet_work park.x int 1 run scoreboard players get #ft_park_x rw.sys
execute store result storage railway:fleet_work park.z int 1 run scoreboard players get #ft_park_z rw.sys
function railway:internal/tasks/fleet_park_position with storage railway:fleet_work park
data merge entity @s {NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}
