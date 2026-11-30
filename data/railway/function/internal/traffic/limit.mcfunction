execute if score #tr_available rw.sys matches -1 run return 1
# A manually introduced obstacle inside the braking envelope causes a hard hold.
scoreboard players operation #candidate rw.sys = @s rw.vel
function railway:internal/movement/braking_distance
execute if score #stopping rw.sys > #tr_available rw.sys run function railway:internal/traffic/unsafe_obstacle
scoreboard players set #low rw.sys 0
scoreboard players operation #high rw.sys = @s rw.cruise
scoreboard players set #iterations rw.sys 0
function railway:internal/traffic/search
execute if score #target rw.sys > #low rw.sys run scoreboard players operation #target rw.sys = #low rw.sys
