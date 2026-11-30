function railway:internal/geometry/prepare_controller
execute unless score #geo_valid rw.sys matches 1 run return 0
scoreboard players operation #train_pos rw.sys = @s rw.pos
execute store result storage railway:physical_work pose.train int 1 run scoreboard players get @s rw.train
scoreboard players set #pa_pose_bad rw.sys 0
function railway:internal/physical/pose_members with storage railway:physical_work pose
function railway:internal/geometry/restore_base
execute if score #pa_pose_bad rw.sys matches 1 run return 0
return 1
