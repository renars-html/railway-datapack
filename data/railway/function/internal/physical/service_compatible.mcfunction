execute store result storage railway:physical_work ctx.network int 1 run scoreboard players get @s rw.auth
execute store result storage railway:physical_work ctx.train int 1 run scoreboard players get @s rw.train
execute store result score #pa_service_ready rw.sys run function railway:internal/recovery/controller_ready with storage railway:scratch ctx
execute unless score #pa_service_ready rw.sys matches 1 run return 0
$execute store result score #pa_service_speed rw.sys run data get storage railway:routes routes.r$(route).cruise
$execute store result score #pa_service_brake rw.sys run data get storage railway:routes routes.r$(route).brake
$execute store result score #pa_service_profile rw.sys run data get storage railway:routes routes.r$(route).profile
execute if score #pa_service_speed rw.sys > #pa_speed rw.sys run return 0
execute if score #pa_service_brake rw.sys < #pa_brake rw.sys run return 0
execute unless score #pa_service_profile rw.sys = #pa_profile rw.sys run return 0
return 1
