scoreboard players set #at_entered rw.sys 1
scoreboard players set #at_valid rw.sys 1
$data modify storage railway:authority_test input set value {network:$(network),train:1}
execute store result score #at_result rw.sys run function railway:api/authority/suspend with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:1,resource:2}
execute store result score #at_result rw.sys run function railway:api/authority/tail_clear with storage railway:authority_test input
execute unless score #at_result rw.sys matches 0 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),train:1}
execute store result score #at_result rw.sys run function railway:api/authority/release with storage railway:authority_test input
execute unless score #at_result rw.sys matches 0 run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r2{owner:1,occupied:1,setting:0} run scoreboard players set #at_valid rw.sys 0
$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "suspended_owner_cannot_release"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
$data modify storage railway:authority_test input set value {network:$(network),train:2147483646}
execute store result score #at_result rw.sys run function railway:api/authority/resume with storage railway:authority_test input
execute unless score #at_result rw.sys matches 0 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
function railway:internal/tasks/authority_next with storage railway:authority_test ctx
$execute store result storage railway:tasks tasks.t$(task).authority_epoch int 1 run scoreboard players get #epoch rw.sys
reload
