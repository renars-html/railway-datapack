$scoreboard players set #cm_cx rw.sys $(x)
$scoreboard players set #cm_cy rw.sys $(y)
$scoreboard players set #cm_cz rw.sys $(z)
$scoreboard players set #cm_max rw.sys $(max_x)
scoreboard players add #cm_cx rw.sys 1
execute if score #cm_cx rw.sys <= #cm_max rw.sys run return run function railway:internal/conflicts/save_cursor
$scoreboard players set #cm_cx rw.sys $(min_x)
$scoreboard players set #cm_max rw.sys $(max_y)
scoreboard players add #cm_cy rw.sys 1
execute if score #cm_cy rw.sys <= #cm_max rw.sys run return run function railway:internal/conflicts/save_cursor
$scoreboard players set #cm_cy rw.sys $(min_y)
$scoreboard players set #cm_max rw.sys $(max_z)
scoreboard players add #cm_cz rw.sys 1
execute if score #cm_cz rw.sys <= #cm_max rw.sys run return run function railway:internal/conflicts/save_cursor
execute store result score #cm_si rw.sys run data get storage railway:conflicts job.segment_index
scoreboard players add #cm_si rw.sys 1
execute store result storage railway:conflicts job.segment_index int 1 run scoreboard players get #cm_si rw.sys
data modify storage railway:conflicts job.stage set value "segment"
