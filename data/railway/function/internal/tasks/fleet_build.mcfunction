$data modify storage railway:fleet_work input set value {network:$(network),path:$(path),resources:[1,2,3,4,5,6,7,8],first_plan:1,speed:7.5,decel:2.5}
scoreboard players operation #ft_cap rw.sys = @s rw.count
execute if score #ft_cap rw.sys matches ..19 run scoreboard players set #ft_cap rw.sys 20
execute store result storage railway:fleet_work input.count int 1 run scoreboard players get #ft_cap rw.sys
execute store result score #ft_ok rw.sys run function railway:api/authority/compile_loop with storage railway:fleet_work input
execute unless score #ft_ok rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$execute store result score #ft_window rw.sys run data get storage railway:authority networks.n$(network).layout.window_size
execute unless score #ft_window rw.sys matches 1..4 run return run function railway:internal/tasks/fleet_capacity_fail with storage railway:task_work ctx
$data modify storage railway:authority_work ctx set value {network:$(network)}
function railway:internal/authority/seal with storage railway:authority_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_shared_layout_compiled"
$execute store result score @s rw.cruise run data get storage railway:authority networks.n$(network).layout.cruise_cap
scoreboard players set @s rw.accel 50
scoreboard players set @s rw.brake 50
$data modify storage railway:scratch ctx set value {id:$(id),network:$(network)}
$data modify storage railway:physical_work request set value {network:$(network)}
execute store result score #ft_ok rw.sys run function railway:internal/physical/bind with storage railway:scratch ctx
execute unless score #ft_ok rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_original_train_bound"
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
function railway:internal/physical/update
# The peer is a persistent empty normal-cart fixture, reused after healthy cleanup.
function railway:internal/tasks/fleet_acquire_pool with storage railway:fleet_work ctx
$execute if data storage railway:tasks tasks.t$(task).report{state:"failed"} run return 0
function railway:internal/tasks/fleet_deploy_peer with storage railway:fleet_work ctx
