$data modify storage railway:authority_work ctx set value {network:$(network),train:$(peer)}
function railway:internal/authority/register_client with storage railway:authority_work ctx
data modify storage railway:authority_work ctx.plan set value 17
function railway:internal/authority/request with storage railway:authority_work ctx
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$execute store result storage railway:authority_work ctx.resource int 1 run data get storage railway:tasks tasks.t$(task).physical_resource
execute store result score #pt_ok rw.sys run function railway:internal/authority/enter with storage railway:authority_work ctx
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "physical_layout_compiled"
# The temporary service profile stays inside the compiled envelope.
$execute store result score @s rw.cruise run data get storage railway:authority networks.n$(network).layout.cruise_cap
scoreboard players set @s rw.accel 50
scoreboard players set @s rw.brake 50
$data modify storage railway:scratch ctx set value {id:$(id),network:$(network)}
$data modify storage railway:physical_work request set value {network:$(network)}
execute store result score #pt_ok rw.sys run function railway:internal/physical/bind with storage railway:scratch ctx
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).report.checks append value "physical_bind_owns_consist"
execute store result score #pt_ok rw.sys run function railway:internal/movement/control_start with storage railway:scratch ctx
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
scoreboard players set #pt_prepared rw.sys 1
