scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "conflict_alternate_path"
execute unless score @s rw.vel matches 0 run return 1
$execute store result storage railway:tasks tasks.t$(task).conflict_held_pos int 1 run scoreboard players get @s rw.pos
$data modify storage railway:conflict_test ctx set value {task:$(task),id:$(id),path:$(geometry)}
$data modify storage railway:conflict_test ctx.graph set from storage railway:geometry paths.p$(geometry).metadata.graph
execute store result storage railway:conflict_test ctx.profile int 1 run scoreboard players get #base_profile rw.sys
$execute store result score #ct_mode rw.sys run data get storage railway:geometry paths.p$(geometry).metadata.switch_mode
execute unless score #ct_mode rw.sys matches 0..1 run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
execute store result storage railway:conflict_test ctx.current_mode int 1 run scoreboard players get #ct_mode rw.sys
scoreboard players set #ct_alt_mode rw.sys 1
scoreboard players operation #ct_alt_mode rw.sys -= #ct_mode rw.sys
execute store result storage railway:conflict_test ctx.mode int 1 run scoreboard players get #ct_alt_mode rw.sys
execute store result score #ct_prepared rw.sys run function railway:internal/tasks/conflict_alternate with storage railway:conflict_test ctx
execute unless score #ct_prepared rw.sys matches 1 run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
