scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "conflict_import_and_reservations"
$data modify storage railway:authority_work create set value {kind:"test",task:$(task)}
execute store result score #ct_ok rw.sys run function railway:internal/authority/create with storage railway:authority_work create
execute unless score #ct_ok rw.sys matches 1 run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
$execute store result storage railway:tasks tasks.t$(task).authority_network int 1 run scoreboard players get #au_id rw.sys
$data modify storage railway:conflict_test network set value {task:$(task)}
execute store result storage railway:conflict_test network.network int 1 run scoreboard players get #au_id rw.sys
$data modify storage railway:conflict_test network.map set from storage railway:tasks tasks.t$(task).conflict_map
$data modify storage railway:conflict_test network.first set from storage railway:tasks tasks.t$(task).conflict_first
$data modify storage railway:conflict_test network.second set from storage railway:tasks tasks.t$(task).conflict_second
$data modify storage railway:conflict_test network.shared set from storage railway:tasks tasks.t$(task).conflict_shared
execute store result score #ct_ok rw.sys run function railway:internal/tasks/conflict_reservations with storage railway:conflict_test network
execute unless score #ct_ok rw.sys matches 1 run return run function railway:internal/tasks/conflict_fail with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
