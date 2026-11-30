scoreboard players set #at_entered rw.sys 1
$execute store result score #hc_epoch rw.sys run data get storage railway:tasks tasks.t$(task).handover_epoch
execute if score #epoch rw.sys = #hc_epoch rw.sys run return 1
scoreboard players set #at_valid rw.sys 1
$execute unless data storage railway:authority networks.n$(network).clients.c1{state:"suspended",plan:7} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).clients.c1.pending{state:"queued",plan:6} run scoreboard players set #at_valid rw.sys 0
# Match a named compound after reading index zero; an indexed node cannot take this filter.
data modify storage railway:authority_test extension_head set value {}
$data modify storage railway:authority_test extension_head set from storage railway:authority networks.n$(network).extensions[0]
execute unless data storage railway:authority_test extension_head{train:1,plan:6} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r4{owner:1,occupied:1} run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_work ctx set value {network:$(network),train:1}
execute store result score #at_result rw.sys run function railway:internal/authority/resume with storage railway:authority_work ctx
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$execute unless data storage railway:authority networks.n$(network).clients.c1{state:"granted",plan:6} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r4{owner:1,occupied:1} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r5{owner:1,occupied:0} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r6{owner:1,setting:0} run scoreboard players set #at_valid rw.sys 0
$execute if data storage railway:authority networks.n$(network).clients.c1.pending run scoreboard players set #at_valid rw.sys 0
$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "handover_resumes_after_reload_without_releasing_tail"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
function railway:internal/tasks/reload_verified with storage railway:task_work ctx
function railway:internal/tasks/authority_next with storage railway:authority_test ctx
