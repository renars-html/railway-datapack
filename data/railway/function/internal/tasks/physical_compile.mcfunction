$data modify storage railway:physical_test input set value {network:$(network),path:$(path),resources:[1,2,3,4,5,6,7,8],first_plan:1,speed:7.5,decel:2.5}
execute store result storage railway:physical_test input.count int 1 run scoreboard players get @s rw.count
execute store result score #pt_ok rw.sys run function railway:api/authority/compile_loop with storage railway:physical_test input
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$execute store result score #pt_length rw.sys run data get storage railway:authority networks.n$(network).layout.length
$execute store result score #pt_window rw.sys run data get storage railway:authority networks.n$(network).layout.window_size
execute unless score #pt_window rw.sys matches ..7 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
scoreboard players operation #pt_index rw.sys = @s rw.pos
scoreboard players operation #pt_index rw.sys *= #eight rw.sys
scoreboard players operation #pt_index rw.sys /= #pt_length rw.sys
scoreboard players add #pt_index rw.sys 2
scoreboard players operation #pt_index rw.sys %= #eight rw.sys
execute store result storage railway:physical_test ctx.index int 1 run scoreboard players get #pt_index rw.sys
function railway:internal/tasks/physical_peer_plan with storage railway:physical_test ctx
