execute store result storage railway:scratch ctx.id int 1 run scoreboard players get @s rw.train
function railway:internal/recovery/ensure
execute unless score @s rw.epoch = #epoch rw.sys run function railway:internal/recovery/begin with storage railway:scratch ctx
function railway:internal/geometry/restore_base
function railway:internal/geometry/prepare_controller
execute unless score #geo_valid rw.sys matches 1 run function railway:internal/geometry/restore_base
execute unless score #geo_valid rw.sys matches 1 run function railway:internal/recovery/cancel
execute unless score #geo_valid rw.sys matches 1 run return run function railway:internal/routes/runtime_fault
function railway:internal/movement/ensure_motion
execute if score @s rw.override matches 0 store result score #valid rw.sys run function railway:internal/movement/validate_runtime with storage railway:scratch ctx
execute if score @s rw.override matches 1 store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 if score @s rw.override matches 0 if score @s rw.recover matches 0 run function railway:internal/movement/fault with storage railway:scratch ctx
execute if score @s rw.traffic matches 1 if score #valid rw.sys matches 1 run function railway:internal/traffic/update
execute if score @s rw.auth matches 1.. if score @s rw.override matches 1 run function railway:internal/physical/override
execute if score @s rw.auth matches 1.. if score #valid rw.sys matches 1 run function railway:internal/physical/update
execute if score @s rw.auth matches 1.. unless score #pa_ready rw.sys matches 1 unless score @s rw.authhalt matches 1 if score @s rw.recover matches 0 run function railway:internal/physical/fault with storage railway:scratch ctx
function railway:internal/recovery/gate
execute if score #recover_permit rw.sys matches 1 if score @s rw.route matches 1.. if score @s rw.auto matches 1 if score @s rw.override matches 0 if score #valid rw.sys matches 1 run function railway:internal/routes/follow
execute if score #recover_permit rw.sys matches 1 run function railway:internal/movement/integrate with storage railway:scratch ctx
scoreboard players operation #train_pos rw.sys = @s rw.pos
execute if score @s rw.auth matches 0 run function railway:internal/movement/move_members with storage railway:scratch ctx
execute if score @s rw.auth matches 1.. if score @s rw.override matches 1 run function railway:internal/movement/move_members with storage railway:scratch ctx
execute if score @s rw.auth matches 1.. if score @s rw.override matches 0 if score #valid rw.sys matches 1 if score #pa_ready rw.sys matches 1 run function railway:internal/movement/move_members with storage railway:scratch ctx
execute if score @s rw.auth matches 1.. if score @s rw.override matches 0 unless score #valid rw.sys matches 1 run function railway:internal/physical/freeze
execute if score @s rw.auth matches 1.. if score @s rw.override matches 0 if score #valid rw.sys matches 1 unless score #pa_ready rw.sys matches 1 run function railway:internal/physical/freeze
execute if score @s rw.traffic matches 1 if score #valid rw.sys matches 1 run function railway:internal/traffic/update
execute if score @s rw.auth matches 1.. if score @s rw.override matches 1 run function railway:internal/physical/override
execute if score @s rw.auth matches 1.. if score #valid rw.sys matches 1 run function railway:internal/physical/update
function railway:internal/geometry/restore_base
