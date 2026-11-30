$execute store result score #tr_a rw.sys run data get storage railway:traffic paths.p$(geometry).blocks.b$(block).start
$execute store result score #tr_b rw.sys run data get storage railway:traffic paths.p$(geometry).blocks.b$(block).end
$execute store result score #tr_owner rw.sys run data get storage railway:traffic paths.p$(geometry).blocks.b$(block).owner
$execute store result score #tr_external rw.sys run data get storage railway:traffic paths.p$(geometry).blocks.b$(block).external
scoreboard players set #tr_overlap rw.sys 0
execute if score #tr_rear rw.sys <= #tr_front rw.sys if score #tr_a rw.sys <= #tr_front rw.sys if score #tr_b rw.sys > #tr_rear rw.sys run scoreboard players set #tr_overlap rw.sys 1
execute if score #tr_rear rw.sys > #tr_front rw.sys if score #tr_a rw.sys <= #tr_front rw.sys run scoreboard players set #tr_overlap rw.sys 1
execute if score #tr_rear rw.sys > #tr_front rw.sys if score #tr_b rw.sys > #tr_rear rw.sys run scoreboard players set #tr_overlap rw.sys 1
execute if score #tr_overlap rw.sys matches 1 if score #tr_owner rw.sys matches 1.. unless score #tr_owner rw.sys = @s rw.train run scoreboard players set #tr_fault rw.sys 1
$execute if score #tr_overlap rw.sys matches 1 if score #tr_owner rw.sys matches 0 run data modify storage railway:traffic paths.p$(geometry).blocks.b$(block).owner set value $(train)
$execute if score #tr_overlap rw.sys matches 0 if score #tr_owner rw.sys = @s rw.train run data modify storage railway:traffic paths.p$(geometry).blocks.b$(block).owner set value 0
scoreboard players set #tr_blocked rw.sys 0
execute if score #tr_external rw.sys matches 1 run scoreboard players set #tr_blocked rw.sys 1
execute if score #tr_owner rw.sys matches 1.. unless score #tr_owner rw.sys = @s rw.train run scoreboard players set #tr_blocked rw.sys 1
execute if score #tr_blocked rw.sys matches 0 run return 1
scoreboard players operation #tr_distance rw.sys = #tr_a rw.sys
scoreboard players operation #tr_distance rw.sys -= @s rw.pos
scoreboard players operation #tr_distance rw.sys %= #fine_length rw.sys
execute if score #tr_distance rw.sys matches ..-1 run scoreboard players operation #tr_distance rw.sys += #fine_length rw.sys
scoreboard players remove #tr_distance rw.sys 5000
execute if score #tr_overlap rw.sys matches 1 run scoreboard players set #tr_distance rw.sys 0
execute if score #tr_distance rw.sys matches ..-1 run scoreboard players set #tr_distance rw.sys 0
execute if score #tr_available rw.sys matches -1 run scoreboard players operation #tr_available rw.sys = #tr_distance rw.sys
execute if score #tr_distance rw.sys < #tr_available rw.sys run scoreboard players operation #tr_available rw.sys = #tr_distance rw.sys
