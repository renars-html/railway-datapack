scoreboard players set #at_entered rw.sys 1
scoreboard players set #at_valid rw.sys 1
$data modify storage railway:authority_test input set value {network:$(network),train:1}
scoreboard players set #task_action rw.sys 0
execute store result score #at_result rw.sys run function railway:api/authority/suspend with storage railway:authority_test input
scoreboard players set #task_action rw.sys 1
execute unless score #at_result rw.sys matches 0 run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).clients.c1{state:"idle"} run scoreboard players set #at_valid rw.sys 0
$scoreboard players set #at_wrong_task rw.sys $(task)
scoreboard players add #at_wrong_task rw.sys 1
$data modify storage railway:authority_test wrong set value {network:$(network)}
execute store result storage railway:authority_test wrong.task int 1 run scoreboard players get #at_wrong_task rw.sys
execute store result score #at_result rw.sys run function railway:internal/tasks/authority_remove with storage railway:authority_test wrong
execute unless score #at_result rw.sys matches 0 run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network) run scoreboard players set #at_valid rw.sys 0
function railway:internal/tasks/authority_cleanup with storage railway:task_work ctx
$execute if data storage railway:authority networks.n$(network) run scoreboard players set #at_valid rw.sys 0
$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "isolated_authority_fixture_cleanup"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx

function railway:internal/tasks/next with storage railway:task_work ctx
