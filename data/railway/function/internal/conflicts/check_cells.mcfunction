execute if score #cm_check_i rw.sys >= #cm_rc rw.sys run return 1
scoreboard players add #cm_check_i rw.sys 1
execute store result storage railway:conflict_work check_cell.resource int 1 run scoreboard players get #cm_check_i rw.sys
execute store result score #cm_check_item rw.sys run function railway:internal/conflicts/check_cell with storage railway:conflict_work check_cell
execute unless score #cm_check_item rw.sys matches 1 run scoreboard players set #cm_check_ok rw.sys 0
return run function railway:internal/conflicts/check_cells with storage railway:conflicts job
