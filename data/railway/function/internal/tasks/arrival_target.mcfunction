$execute store result score #arrival_count rw.sys run data get storage railway:routes routes.r$(route).stops
execute if score #arrival_index rw.sys matches ..-1 run scoreboard players operation #arrival_index rw.sys += #arrival_count rw.sys
execute store result storage railway:task_work ctx.index int 1 run scoreboard players get #arrival_index rw.sys
function railway:internal/geometry/prepare_controller
function railway:internal/tasks/arrival_position with storage railway:task_work ctx
function railway:internal/geometry/restore_base
