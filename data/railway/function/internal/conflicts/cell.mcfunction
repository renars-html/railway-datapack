scoreboard players set #cm_entered rw.sys 1
execute store result score #cm_processed rw.sys run data get storage railway:conflicts job.processed
execute if score #cm_processed rw.sys matches 8192.. run return run function railway:internal/conflicts/fail_limit with storage railway:conflicts active_job
function railway:internal/conflicts/touch with storage railway:conflicts job.box
execute unless data storage railway:conflicts active_job run return 0
scoreboard players add #cm_processed rw.sys 1
execute store result storage railway:conflicts job.processed int 1 run scoreboard players get #cm_processed rw.sys
function railway:internal/conflicts/save_progress with storage railway:conflicts active_job
function railway:internal/conflicts/advance_cell with storage railway:conflicts job.box
