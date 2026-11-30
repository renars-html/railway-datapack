$execute unless data storage railway:authority networks.n$(network) if score @s rw.auth matches 0 run return 1
scoreboard players set #pt_active rw.sys 0
execute as @e[type=minecraft:marker,tag=railway.active] run scoreboard players add #pt_active rw.sys 1
execute unless score #pt_active rw.sys matches 1 run return 0
execute store result score #pt_proved rw.sys run function railway:internal/tasks/physical_cleanup_check with storage railway:physical_test cleanup
execute unless score #pt_proved rw.sys matches 1 run return 0
scoreboard players set @s rw.auth 0
scoreboard players set @s rw.authhalt 0
scoreboard players set @s rw.authdirty 0
scoreboard players set @s rw.authwait 0
function railway:internal/tasks/authority_cleanup with storage railway:task_work ctx
$data remove storage railway:tasks tasks.t$(task).report.physical_cleanup_pending
return 1
