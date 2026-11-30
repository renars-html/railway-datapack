scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "prepare_obstacle"
execute unless score @s rw.vel matches 0 run return 1
function railway:internal/routes/clear with storage railway:task_work ctx
function railway:internal/geometry/prepare_controller
function railway:internal/traffic/update
# Select an unoccupied section in front with enough braking room, even for 64 carts.
scoreboard players operation #test_block rw.sys = @s rw.pos
scoreboard players operation #test_block rw.sys *= #eight rw.sys
scoreboard players operation #test_block rw.sys /= #fine_length rw.sys
scoreboard players add #test_block rw.sys 1
scoreboard players operation #test_block rw.sys %= #eight rw.sys
scoreboard players set #test_attempts rw.sys 0
function railway:internal/tasks/find_block with storage railway:task_work ctx
function railway:internal/geometry/restore_base
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return run function railway:internal/tasks/finish with storage railway:task_work ctx
function railway:internal/movement/control_start with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
