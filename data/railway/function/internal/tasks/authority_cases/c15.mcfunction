scoreboard players set #at_valid rw.sys 1
scoreboard players set #at_fill rw.sys 0
function railway:internal/tasks/authority_fill
$execute store result score #at_queue rw.sys run data get storage railway:authority networks.n$(network).queue
execute unless score #at_queue rw.sys matches 32 run scoreboard players set #at_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).clients.c132{state:"idle"} run scoreboard players set #at_valid rw.sys 0
$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "bounded_queue_backpressure"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
function railway:internal/tasks/authority_next with storage railway:authority_test ctx
