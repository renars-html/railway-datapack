scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "fleet_prepare"
execute unless score @s rw.vel matches 0 run return 1
function railway:internal/routes/clear with storage railway:task_work ctx
$data modify storage railway:authority_work create set value {kind:"test",task:$(task)}
execute store result score #ft_ok rw.sys run function railway:internal/authority/create with storage railway:authority_work create
execute unless score #ft_ok rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$execute store result storage railway:tasks tasks.t$(task).authority_network int 1 run scoreboard players get #au_id rw.sys
$execute store result storage railway:tasks tasks.t$(task).report.network int 1 run scoreboard players get #au_id rw.sys
$execute store result storage railway:tasks tasks.t$(task).report.primary_carts int 1 run scoreboard players get @s rw.count
$data modify storage railway:tasks tasks.t$(task).report.peer_carts set value 20
$data modify storage railway:fleet_work ctx set value {task:$(task),id:$(id),path:$(geometry)}
execute store result storage railway:fleet_work ctx.network int 1 run scoreboard players get #au_id rw.sys
execute store result storage railway:physical_test ctx.network int 1 run scoreboard players get #au_id rw.sys
scoreboard players set #pt_resource rw.sys 1
function railway:internal/tasks/physical_resources
scoreboard players set #ft_prepared rw.sys 0
function railway:internal/tasks/fleet_build with storage railway:fleet_work ctx
$execute unless data storage railway:tasks tasks.t$(task).report{state:"failed"} unless score #ft_prepared rw.sys matches 1 run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
