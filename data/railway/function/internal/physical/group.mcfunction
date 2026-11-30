scoreboard players set #pa_group_count rw.sys 0
scoreboard players set #pa_group_bad rw.sys 0
execute as @e[type=minecraft:marker,tag=railway.active] run function railway:internal/physical/group_member with storage railway:physical_work ctx
execute unless score #pa_group_bad rw.sys matches 0 run return 0
execute unless score #pa_group_count rw.sys matches 1..2 run return 0
execute if score #pa_layout_version rw.sys matches 1 unless score #pa_group_count rw.sys matches 1 run return 0
return 1
