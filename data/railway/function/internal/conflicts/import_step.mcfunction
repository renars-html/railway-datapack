execute if score #cm_ii rw.sys >= #cm_rc rw.sys run return 1
execute store result storage railway:conflict_work import_ctx.index int 1 run scoreboard players get #cm_ii rw.sys
execute store result score #cm_item_ok rw.sys run function railway:internal/conflicts/import_read with storage railway:conflict_work import_ctx
execute unless score #cm_item_ok rw.sys matches 1 run return 0
scoreboard players add #cm_ii rw.sys 1
return run function railway:internal/conflicts/import_step with storage railway:conflict_work import_ctx
