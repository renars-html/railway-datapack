execute store success score #repair_teleport rw.sys run teleport @s ~ ~ ~
execute unless score #repair_teleport rw.sys matches 1 run return 0
$scoreboard players set @s rw.geom $(path)
$data modify entity @s data.path_geometry set from storage railway:geometry paths.p$(path).metadata
function railway:internal/geometry/prepare_controller
function railway:internal/movement/ensure_motion
$scoreboard players set @s rw.pos $(pos)
$scoreboard players set @s rw.authpos $(pos)
$scoreboard players set @s rw.count $(count)
scoreboard players operation @s rw.phase = @s rw.pos
scoreboard players operation @s rw.phase /= #thousand rw.sys
scoreboard players set @s rw.run 0
scoreboard players set @s rw.vel 0
scoreboard players set @s rw.emerg 1
scoreboard players set @s rw.authhalt 1
scoreboard players set @s rw.override 1
scoreboard players set @s rw.route 0
scoreboard players set @s rw.auto 0
scoreboard players set @s rw.station 0
function railway:internal/recovery/cancel
$data modify storage railway:scratch ctx set value {id:$(id)}
scoreboard players operation #train_pos rw.sys = @s rw.pos
function railway:internal/movement/move_members with storage railway:scratch ctx
scoreboard players set @s rw.override 0
execute store result score #repair_pose rw.sys run function railway:internal/physical/validate_pose
function railway:internal/geometry/restore_base
return run scoreboard players get #repair_pose rw.sys
