$execute unless data storage railway:authority networks.n$(network).layout{version:2} run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$execute store result score #pt_rolling rw.sys run data get storage railway:authority networks.n$(network).clients.c$(id).plan
execute unless score #pt_rolling rw.sys matches 9..16 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:authority_work ctx set value {network:$(network),train:$(peer),plan:17,resource:$(resource)}
execute store result score #pt_ok rw.sys run function railway:internal/authority/request with storage railway:authority_work ctx
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
execute store result score #pt_ok rw.sys run function railway:internal/authority/enter with storage railway:authority_work ctx
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
execute store result score #pt_ok rw.sys run function railway:internal/physical/ready
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
function railway:internal/authority/tail_clear with storage railway:authority_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "released_rear_can_be_owned_by_peer"
