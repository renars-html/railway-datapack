data modify storage railway:api result set value {ok:0b,error:"Two distinct ready simple closed geometries in the same current graph; tile 8, 12, 16 or 32; one conflict compiler at a time."}
$data modify storage railway:conflict_work raw set value {first:$(first),second:$(second),tile:$(tile)}
scoreboard players set #cm_first rw.sys 0
scoreboard players set #cm_second rw.sys 0
scoreboard players set #cm_tile rw.sys 0
execute store result score #cm_first rw.sys run data get storage railway:conflict_work raw.first
execute store result score #cm_second rw.sys run data get storage railway:conflict_work raw.second
execute store result score #cm_tile rw.sys run data get storage railway:conflict_work raw.tile
execute unless score #cm_first rw.sys matches 1..2147483646 run return 0
execute unless score #cm_second rw.sys matches 1..2147483646 run return 0
execute if score #cm_first rw.sys = #cm_second rw.sys run return 0
execute unless score #cm_tile rw.sys matches 8 unless score #cm_tile rw.sys matches 12 unless score #cm_tile rw.sys matches 16 unless score #cm_tile rw.sys matches 32 run return 0
execute store result storage railway:conflict_work ctx.first int 1 run scoreboard players get #cm_first rw.sys
execute store result storage railway:conflict_work ctx.second int 1 run scoreboard players get #cm_second rw.sys
execute store result storage railway:conflict_work ctx.tile int 1 run scoreboard players get #cm_tile rw.sys
return run function railway:internal/conflicts/compile with storage railway:conflict_work ctx
