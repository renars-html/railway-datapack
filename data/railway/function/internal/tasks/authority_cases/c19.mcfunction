scoreboard players set #at_entered rw.sys 1
scoreboard players set #at_valid rw.sys 1
$data modify storage railway:authority_test input set value {network:$(network),train:1,plan:7}
execute store result score #at_result rw.sys run function railway:api/authority/extend with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$execute unless data storage railway:authority networks.n$(network).clients.c1{state:"granted",plan:4} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).clients.c1.pending{state:"queued",plan:7} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r6{owner:2,occupied:1,setting:1} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r7{owner:2} run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:1,plan:6}
execute store result score #at_result rw.sys run function railway:api/authority/extend with storage railway:authority_test input
execute unless score #at_result rw.sys matches 0 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:1,plan:7}
execute store result score #at_result rw.sys run function railway:api/authority/extend with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:1}
execute store result score #at_result rw.sys run function railway:api/authority/release with storage railway:authority_test input
execute unless score #at_result rw.sys matches 0 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:1,resource:3}
execute store result score #at_result rw.sys run function railway:api/authority/tail_clear with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r3{owner:0,occupied:0} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r4{owner:1,occupied:1} run scoreboard players set #at_valid rw.sys 0
$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "denied_extension_retains_old_plan_and_tail_callbacks"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
function railway:internal/tasks/authority_next with storage railway:authority_test ctx
