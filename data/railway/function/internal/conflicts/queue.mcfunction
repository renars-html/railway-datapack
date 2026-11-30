$execute if data storage railway:conflicts cache.p$(first)_p$(second)_t$(tile) run return run function railway:internal/conflicts/cached with storage railway:conflict_work ctx
$execute if data storage railway:conflicts job{first:$(first),second:$(second),tile:$(tile)} run return run function railway:internal/conflicts/active_result
execute if data storage railway:conflicts active_job run return 0
scoreboard players set #cm_id rw.sys 0
execute store result score #cm_id rw.sys run data get storage railway:conflicts next_id
execute if score #cm_id rw.sys matches 2147483646.. run return 0
scoreboard players add #cm_id rw.sys 1
execute store result storage railway:conflicts next_id int 1 run scoreboard players get #cm_id rw.sys
execute store result storage railway:conflict_work ctx.id int 1 run scoreboard players get #cm_id rw.sys
return run function railway:internal/conflicts/new_job with storage railway:conflict_work ctx
