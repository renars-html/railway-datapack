$data modify storage railway:deploy ctx set value {id:$(peer),network:$(network)}
$execute store result score #ft_length rw.sys run data get storage railway:authority networks.n$(network).layout.length
scoreboard players operation #ft_section rw.sys = @s rw.pos
scoreboard players operation #ft_section rw.sys *= #eight rw.sys
scoreboard players operation #ft_section rw.sys /= #ft_length rw.sys
scoreboard players add #ft_section rw.sys 4
scoreboard players operation #ft_section rw.sys %= #eight rw.sys
execute store result storage railway:deploy ctx.section int 1 run scoreboard players get #ft_section rw.sys
$data modify storage railway:deploy raw set value {train:$(peer),network:$(network)}
execute store result storage railway:deploy raw.section int 1 run scoreboard players get #ft_section rw.sys
execute store result score #ft_ok rw.sys run function railway:internal/physical/deploy with storage railway:deploy ctx
execute unless score #ft_ok rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
$data modify storage railway:tasks tasks.t$(task).fleet.monitor_ready set value 1b
$data modify storage railway:tasks tasks.t$(task).report.checks append value "fleet_peer_deployed_under_grant"
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$data modify storage railway:scratch ctx set value {id:$(id)}
execute store result score #ft_ok rw.sys run function railway:internal/movement/control_start with storage railway:scratch ctx
execute unless score #ft_ok rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
scoreboard players set #ft_prepared rw.sys 1
function railway:internal/tasks/next with storage railway:task_work ctx
