scoreboard players set #at_entered rw.sys 1
scoreboard players set #at_valid rw.sys 1
$data modify storage railway:authority_work ctx set value {network:$(network),train:1}
function railway:internal/authority/resume with storage railway:authority_work ctx
$data modify storage railway:authority_test input set value {network:$(network),train:1,resource:2}
execute store result score #at_result rw.sys run function railway:api/authority/tail_clear with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$execute unless data storage railway:authority networks.n$(network).resources.r2{owner:0,occupied:0,setting:-1} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r3{owner:1} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).clients.c2{state:"queued"} run scoreboard players set #at_valid rw.sys 0
$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "junction_tail_clear_keeps_exit_reserved"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
function railway:internal/tasks/authority_next with storage railway:authority_test ctx
