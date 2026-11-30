$execute store success score #ft_park_ok rw.sys run teleport @s ~$(x) ~ ~$(z)
execute unless score #ft_park_ok rw.sys matches 1 run return 0
scoreboard players add #ft_parked rw.sys 1
return 1
