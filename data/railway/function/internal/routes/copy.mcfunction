$execute unless data storage railway:routes routes.r$(source){state:"ready"} run return 0
execute store result score #copy_id rw.sys run data get storage railway:routes next_id
execute if score #copy_id rw.sys matches 2147483646.. run return 0
scoreboard players add #copy_id rw.sys 1
execute store result storage railway:routes next_id int 1 run scoreboard players get #copy_id rw.sys
execute store result storage railway:route_work copy.destination int 1 run scoreboard players get #copy_id rw.sys
return run function railway:internal/routes/store_copy with storage railway:route_work copy
