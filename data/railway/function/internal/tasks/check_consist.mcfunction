$data modify storage railway:task_work expected set from storage railway:tasks tasks.t$(task).membership
$execute store success score #test_changed rw.sys run data modify storage railway:task_work expected set from storage railway:state trains.t$(id).carts
execute if score #test_changed rw.sys matches 1 run return run function railway:internal/tasks/membership_fail with storage railway:task_work ctx
function railway:internal/geometry/prepare_controller
scoreboard players operation #train_pos rw.sys = @s rw.pos
scoreboard players set #test_bad_cart rw.sys 0
$execute as @e[tag=railway.cart,scores={rw.train=$(id)}] run function railway:internal/tasks/check_cart with storage railway:task_work ctx
function railway:internal/geometry/restore_base
execute if score #test_bad_cart rw.sys matches 1 run function railway:internal/tasks/cargo_pose_fail with storage railway:task_work ctx
