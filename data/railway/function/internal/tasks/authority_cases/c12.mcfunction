scoreboard players set #at_entered rw.sys 1
scoreboard players set #at_valid rw.sys 1
$data modify storage railway:authority_test input set value {network:$(network),train:2,resource:3}
execute store result score #at_result rw.sys run function railway:api/authority/enter with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:2,resource:3}
execute store result score #at_result rw.sys run function railway:api/authority/tail_clear with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:2,resource:2}
execute store result score #at_result rw.sys run function railway:api/authority/enter with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:2,resource:2}
execute store result score #at_result rw.sys run function railway:api/authority/tail_clear with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:2,resource:1}
execute store result score #at_result rw.sys run function railway:api/authority/enter with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:2,resource:1}
execute store result score #at_result rw.sys run function railway:api/authority/tail_clear with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).clients.c2{state:"idle"} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r1{owner:0,occupied:0,setting:-1} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r2{owner:0,occupied:0,setting:-1} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r3{owner:0,occupied:0,setting:-1} run scoreboard players set #at_valid rw.sys 0
$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "complete_tail_clear_releases_locks"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
function railway:internal/tasks/authority_next with storage railway:authority_test ctx
