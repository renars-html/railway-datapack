scoreboard players operation #pa_index rw.sys = @s rw.pos
scoreboard players operation #pa_index rw.sys *= #eight rw.sys
scoreboard players operation #pa_index rw.sys /= #pa_length rw.sys
execute store result storage railway:physical_work ctx.index int 1 run scoreboard players get #pa_index rw.sys
function railway:internal/physical/read_plan with storage railway:physical_work ctx
