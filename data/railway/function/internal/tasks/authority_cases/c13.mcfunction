scoreboard players set #at_entered rw.sys 1
scoreboard players set #at_valid rw.sys 1
$data modify storage railway:authority_test input set value {network:$(network),train:1,plan:1}
execute store result score #at_result rw.sys run function railway:api/authority/request with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:2,plan:2}
execute store result score #at_result rw.sys run function railway:api/authority/request with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:1}
execute store result score #at_result rw.sys run function railway:api/authority/cancel with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$execute unless data storage railway:authority networks.n$(network).clients.c2{state:"granted",ticket:5} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).clients.c1{state:"idle"} run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:2}
execute store result score #at_result rw.sys run function railway:api/authority/release with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "queued_cancellation_and_ticket_identity"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
function railway:internal/tasks/authority_next with storage railway:authority_test ctx
