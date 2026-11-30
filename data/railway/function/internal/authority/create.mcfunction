execute store result score #au_id rw.sys run data get storage railway:authority next_id
execute if score #au_id rw.sys matches 2147483646.. run return 0
scoreboard players add #au_id rw.sys 1
execute store result storage railway:authority next_id int 1 run scoreboard players get #au_id rw.sys
execute store result storage railway:authority_work create.network int 1 run scoreboard players get #au_id rw.sys
return run function railway:internal/authority/new with storage railway:authority_work create
