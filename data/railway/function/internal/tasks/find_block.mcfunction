execute if score #test_attempts rw.sys matches 8.. run return run function railway:internal/tasks/action_fail with storage railway:task_work ctx
execute store result storage railway:task_work ctx.block int 1 run scoreboard players get #test_block rw.sys
execute store result score #test_block_free rw.sys run function railway:internal/tasks/occupy_block with storage railway:task_work ctx
execute if score #test_block_free rw.sys matches 1 run return 1
scoreboard players add #test_attempts rw.sys 1
scoreboard players add #test_block rw.sys 1
scoreboard players operation #test_block rw.sys %= #eight rw.sys
return run function railway:internal/tasks/find_block with storage railway:task_work ctx
