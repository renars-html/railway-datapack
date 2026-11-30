scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "authority_backend"
$data modify storage railway:authority_test ctx set value {task:$(task)}
$data modify storage railway:authority_test ctx.network set from storage railway:tasks tasks.t$(task).authority_network
$data modify storage railway:tasks tasks.t$(task).report.authority_case set from storage railway:tasks tasks.t$(task).authority_case
$data modify storage railway:authority_test ctx.case set from storage railway:tasks tasks.t$(task).authority_case
scoreboard players set #at_entered rw.sys 0
function railway:internal/tasks/authority_case with storage railway:authority_test ctx
execute unless score #at_entered rw.sys matches 1 run function railway:internal/tasks/authority_not_entered with storage railway:task_work ctx
