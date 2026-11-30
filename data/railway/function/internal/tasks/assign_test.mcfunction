$data modify storage railway:scratch ctx set value {id:$(id),route:$(route)}
execute store result score #task_ready rw.sys run function railway:internal/routes/assign with storage railway:scratch ctx
execute unless score #task_ready rw.sys matches 1 run return run function railway:internal/tasks/action_fail with storage railway:task_work ctx
execute store result score #task_ready rw.sys run function railway:internal/traffic/enable_controller
execute unless score #task_ready rw.sys matches 1 run return run function railway:internal/tasks/action_fail with storage railway:task_work ctx
execute store result score #task_ready rw.sys run function railway:internal/movement/control_start with storage railway:task_work ctx
execute unless score #task_ready rw.sys matches 1 run function railway:internal/tasks/action_fail with storage railway:task_work ctx
