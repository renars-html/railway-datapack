execute store result storage railway:task_work ctx.original int 1 run scoreboard players get @s rw.route
execute store result storage railway:task_work ctx.geometry int 1 run scoreboard players get @s rw.geom
return run function railway:internal/tasks/start_prepared with storage railway:task_work ctx
