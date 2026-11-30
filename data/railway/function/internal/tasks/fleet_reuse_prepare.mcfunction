$data modify storage railway:tasks tasks.t$(task).fleet.peer set value $(peer)
$data modify storage railway:tasks tasks.t$(task).report.peer set value $(peer)
$data modify storage railway:tasks active.peer set value $(peer)
$execute unless data storage railway:state trains.t$(peer){state:"pooled",test_pool:1b} run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$execute if entity @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(peer)}] run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).fleet.membership set from storage railway:state trains.t$(peer).carts
$data modify storage railway:state trains.t$(peer).test_task set value $(task)
$execute as @e[tag=railway.fleet_test,scores={rw.train=$(peer)}] run function railway:internal/tasks/fleet_tag with storage railway:fleet_work ctx
data modify storage railway:tasks fleet_pool.ready set value 0b
