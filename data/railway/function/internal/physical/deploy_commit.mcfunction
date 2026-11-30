teleport @s ~ ~ ~
$data modify entity @s data.path_geometry set from storage railway:geometry paths.p$(path).metadata
$scoreboard players set @s rw.geom $(path)
$scoreboard players set @s rw.pos $(section)
scoreboard players operation @s rw.pos *= #dp_length rw.sys
scoreboard players operation @s rw.pos /= #eight rw.sys
scoreboard players operation #dp_half rw.sys = #dp_length rw.sys
scoreboard players operation #dp_half rw.sys /= #sixteen rw.sys
scoreboard players operation @s rw.pos += #dp_half rw.sys
scoreboard players operation #dp_expected_pos rw.sys = @s rw.pos
execute store result storage railway:deploy status.requested_progress int 1 run scoreboard players get @s rw.pos
scoreboard players operation @s rw.authpos = @s rw.pos
scoreboard players operation @s rw.count = #expected rw.sys
scoreboard players operation @s rw.epoch = #epoch rw.sys
scoreboard players set @s rw.run 0
scoreboard players set @s rw.vel 0
scoreboard players set @s rw.override 1
scoreboard players set @s rw.emerg 0
scoreboard players set @s rw.signal 0
scoreboard players set @s rw.station 0
scoreboard players set @s rw.route 0
scoreboard players set @s rw.auto 0
scoreboard players set @s rw.traffic 0
scoreboard players set @s rw.authhalt 0
scoreboard players set @s rw.authdirty 0
scoreboard players set @s rw.authwait 0
$scoreboard players set @s rw.auth $(network)
scoreboard players set @s rw.accel 50
$execute store result score @s rw.brake run data get storage railway:authority networks.n$(network).layout.brake_min
execute if score @s rw.brake matches ..49 run scoreboard players set @s rw.brake 50
function railway:internal/geometry/prepare_controller
execute unless score #geo_valid rw.sys matches 1 run return run function railway:internal/physical/deploy_fault with storage railway:deploy ctx
function railway:internal/movement/ensure_motion
execute store result storage railway:deploy status.actual_progress int 1 run scoreboard players get @s rw.pos
execute unless score @s rw.pos = #dp_expected_pos rw.sys run return run function railway:internal/physical/deploy_fault with storage railway:deploy ctx
function railway:internal/recovery/cancel
scoreboard players set @s rw.cruise 7500000
scoreboard players operation @s rw.cruise /= #speed_factor rw.sys
$execute store result score #dp_speed rw.sys run data get storage railway:authority networks.n$(network).layout.cruise_cap
execute if score @s rw.cruise > #dp_speed rw.sys run scoreboard players operation @s rw.cruise = #dp_speed rw.sys
scoreboard players operation #train_pos rw.sys = @s rw.pos
scoreboard players operation @s rw.phase = @s rw.pos
scoreboard players operation @s rw.phase /= #thousand rw.sys
$data modify storage railway:scratch ctx set value {id:$(id)}
data modify storage railway:deploy status.step set value "cart_positions"
function railway:internal/movement/move_members with storage railway:scratch ctx
scoreboard players set @s rw.override 0
tag @s add railway.active
data modify storage railway:deploy status.step set value "authority_readiness"
data modify storage railway:deploy status.origin set from entity @s Pos
function railway:internal/physical/update
execute unless score #pa_ready rw.sys matches 1 run return run function railway:internal/physical/deploy_fault with storage railway:deploy ctx
data modify storage railway:deploy status.step set value "pose_validation"
execute at @s store result score #dp_pose rw.sys run function railway:internal/physical/validate_pose
execute unless score #dp_pose rw.sys matches 1 run return run function railway:internal/physical/deploy_fault with storage railway:deploy ctx
function railway:internal/geometry/restore_base
execute unless score #pa_ready rw.sys matches 1 run return run function railway:internal/physical/deploy_fault with storage railway:deploy ctx
$data modify storage railway:state trains.t$(id).deployment.state set value "ready"
$data modify storage railway:state trains.t$(id).state set value "stopped"
return 1
