scoreboard players set #at_entered rw.sys 1
scoreboard players set #at_valid rw.sys 1
$data modify storage railway:authority_test input set value {network:$(network),train:1,plan:1}
execute store result score #at_result rw.sys run function railway:api/authority/request with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$data modify storage railway:authority_test input set value {network:$(network),train:1,resource:3}
execute store result score #at_result rw.sys run function railway:api/authority/enter with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:2,plan:8}
execute store result score #at_result rw.sys run function railway:api/authority/request with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$data modify storage railway:authority_test input set value {network:$(network),train:2,resource:6}
execute store result score #at_result rw.sys run function railway:api/authority/enter with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
scoreboard players set #at_fill rw.sys 0
function railway:internal/tasks/authority_fill
$execute store result score #at_queue rw.sys run data get storage railway:authority networks.n$(network).queue
execute unless score #at_queue rw.sys matches 32 run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).clients.c132{state:"idle"} run scoreboard players set #at_valid rw.sys 0
$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "bounded_queue_backpressure"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
function railway:internal/tasks/authority_next with storage railway:authority_test ctx
