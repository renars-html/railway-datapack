data modify storage railway:authority_work create set value {kind:"test"}
$data modify storage railway:authority_work create.task set value $(task)
execute store result score #at_result rw.sys run function railway:internal/authority/create with storage railway:authority_work create
execute unless score #at_result rw.sys matches 1 run return run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
$execute store result storage railway:tasks tasks.t$(task).authority_network int 1 run scoreboard players get #au_id rw.sys
$data modify storage railway:tasks tasks.t$(task).authority_case set value 0
