# Idempotent terminal cleanup, with no cart creation or cargo writes.
execute unless data storage railway:tasks active run return 0
function railway:internal/movement/control_emergency_stop with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task){conflict_phase:1b} run function railway:internal/tasks/conflict_cleanup with storage railway:task_work ctx
function railway:internal/tasks/clear_external with storage railway:task_work ctx
execute store result score #valid rw.sys run function railway:internal/movement/validate with storage railway:task_work ctx
$execute if data storage railway:tasks tasks.t$(task){physical_phase:1b} run function railway:internal/tasks/physical_cleanup with storage railway:task_work ctx
$execute unless data storage railway:tasks tasks.t$(task){physical_phase:1b} run function railway:internal/tasks/authority_cleanup with storage railway:task_work ctx
$execute unless score #valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.needs_manual set value 1b
execute if score #valid rw.sys matches 1 run function railway:internal/tasks/restore with storage railway:task_work ctx
$data remove storage railway:tasks tasks.t$(task).report.suspension_reason
$execute store result storage railway:tasks tasks.t$(task).report.checks_passed int 1 run data get storage railway:tasks tasks.t$(task).report.checks
$data modify storage railway:tasks last_report set from storage railway:tasks tasks.t$(task).report
$data remove storage railway:tasks tasks.t$(task).cargo
$data remove storage railway:tasks tasks.t$(task).membership
data remove storage railway:tasks active
data modify storage railway:tasks completion set from storage railway:tasks last_report
data remove storage railway:tasks completion.checks
tellraw @a [{"text":"[Railway] Automated test finished: "},{"type":"nbt","source":"storage","storage":"railway:tasks","nbt":"completion","interpret":false}]
return 1
