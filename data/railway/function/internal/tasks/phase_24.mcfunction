scoreboard players set #phase_entered rw.sys 1
$data modify storage railway:tasks tasks.t$(task).report.phase set value "bound_service_prepare"
$data modify storage railway:physical_test variant set value {route:$(original),speed:7.5,accel:2.5,decel:2.5,dwell:60}
execute store result score #pt_ok rw.sys run function railway:api/route/reprofile with storage railway:physical_test variant
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).physical_service set from storage railway:api result.route
function railway:internal/tasks/next with storage railway:task_work ctx
