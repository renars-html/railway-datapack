$execute if data storage railway:routes routes.r$(route){state:"failed"} run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$execute unless data storage railway:routes routes.r$(route){state:"ready"} run return 1
$data modify storage railway:tasks tasks.t$(task).report.checks append value "bound_service_variant_ready"
$data modify storage railway:scratch ctx set value {id:$(id),route:$(route)}
execute store result score #pt_ok rw.sys run function railway:internal/routes/assign with storage railway:scratch ctx
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "bound_compatible_service_assigned"
execute store result score #pt_ok rw.sys run function railway:internal/movement/control_start with storage railway:scratch ctx
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
function railway:internal/tasks/next with storage railway:task_work ctx
