$execute unless data storage railway:geometry paths.p$(path){state:"ready"} run return 0
$data modify storage railway:physical_work freeze_meta set from storage railway:geometry paths.p$(path).metadata
scoreboard players operation #pa_global_offset rw.sys = #offset rw.dev
$scoreboard players set #offset rw.dev $(offset)
function railway:internal/physical/freeze_globals with storage railway:physical_work freeze_meta
scoreboard players operation @s rw.pos = @s rw.authpos
scoreboard players operation @s rw.phase = @s rw.pos
scoreboard players operation @s rw.phase /= #thousand rw.sys
scoreboard players operation #train_pos rw.sys = @s rw.pos
$execute positioned 0.0 0.0 0.0 positioned ~$(x) ~$(y) ~$(z) run function railway:internal/movement/move_members with storage railway:scratch ctx
scoreboard players operation #offset rw.dev = #pa_global_offset rw.sys
