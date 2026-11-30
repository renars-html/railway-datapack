execute if score #ct_i rw.sys >= #ct_count rw.sys run return 1
execute store result storage railway:conflict_test inspect.index int 1 run scoreboard players get #ct_i rw.sys
function railway:internal/tasks/conflict_scan_cell with storage railway:conflict_test inspect
scoreboard players add #ct_i rw.sys 1
return run function railway:internal/tasks/conflict_scan with storage railway:conflict_test inspect
