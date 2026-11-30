scoreboard players set #at_entered rw.sys 1
$execute store result score #at_epoch rw.sys run data get storage railway:tasks tasks.t$(task).authority_epoch
execute if score #epoch rw.sys = #at_epoch rw.sys run return 1
scoreboard players set #at_valid rw.sys 1
$execute unless data storage railway:authority networks.n$(network).clients.c1{state:"suspended"} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r2{owner:1,occupied:1,setting:0} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).clients.c2{state:"queued",ticket:2} run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).clients.c3{state:"queued",ticket:3} run scoreboard players set #at_valid rw.sys 0
$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "authority_reload_keeps_occupancy_and_fifo"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
function railway:internal/tasks/reload_verified with storage railway:task_work ctx
function railway:internal/tasks/authority_next with storage railway:authority_test ctx
