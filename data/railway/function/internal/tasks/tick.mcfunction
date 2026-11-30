data modify storage railway:task_work ctx set from storage railway:tasks active
scoreboard players set #task_action rw.sys 1
scoreboard players set #api_silent rw.sys 1
execute in minecraft:overworld run function railway:internal/tasks/dispatch with storage railway:task_work ctx
scoreboard players set #task_action rw.sys 0
scoreboard players set #api_silent rw.sys 0
