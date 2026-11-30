$execute store result score #test_block rw.sys run data get storage railway:tasks tasks.t$(task).external_block
execute unless score #test_block rw.sys matches 0..7 run return 1
execute store result storage railway:task_work ctx.block int 1 run scoreboard players get #test_block rw.sys
function railway:internal/tasks/release_external with storage railway:task_work ctx
