$data modify storage railway:tasks fleet_pool set value {train:$(peer),ready:0b,count:20}
$data modify storage railway:tasks tasks.t$(task).fleet.peer set value $(peer)
$data modify storage railway:tasks tasks.t$(task).report.peer set value $(peer)
$data modify storage railway:tasks active.peer set value $(peer)
$data modify storage railway:scratch ctx set value {id:$(peer)}
$data modify storage railway:scratch owner set from storage railway:state trains.t$(id).owner
execute store result score #ft_created rw.sys summon minecraft:marker run function railway:internal/registry/create with storage railway:scratch ctx
execute unless score #ft_created rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$execute as @e[type=minecraft:marker,tag=railway.controller,scores={rw.train=$(peer)}] run function railway:internal/tasks/fleet_tag with storage railway:fleet_work ctx
$data modify storage railway:state trains.t$(peer).test_task set value $(task)
$data modify storage railway:state trains.t$(peer).test_pool set value 1b
scoreboard players set #ft_car rw.sys 0
function railway:internal/tasks/fleet_spawn_next with storage railway:fleet_work ctx
$data modify storage railway:tasks tasks.t$(task).fleet.membership set from storage railway:state trains.t$(peer).carts
