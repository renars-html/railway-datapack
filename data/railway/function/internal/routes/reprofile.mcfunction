$execute unless data storage railway:route_work variant_request{source:$(source)} run return 0
$execute unless data storage railway:routes routes.r$(source){state:"ready"} run return 0
$execute store result score #variant_profile rw.sys run data get storage railway:routes routes.r$(source).profile
execute unless score #variant_profile rw.sys = #base_profile rw.sys run return 0
execute if data storage railway:routes active_job run return 0
function railway:internal/geometry/restore_base
scoreboard players set #variant_geometry rw.sys 0
$execute if data storage railway:routes routes.r$(source).geometry store result score #variant_geometry rw.sys run data get storage railway:routes routes.r$(source).geometry
execute store result storage railway:route_work ctx.geometry int 1 run scoreboard players get #variant_geometry rw.sys
execute store result storage railway:route_work path_request.path int 1 run scoreboard players get #variant_geometry rw.sys
execute if score #variant_geometry rw.sys matches 1.. store result score #variant_ok rw.sys run function railway:internal/routes/path_profile with storage railway:route_work ctx
execute if score #variant_geometry rw.sys matches 1.. unless score #variant_ok rw.sys matches 1 run return 0
# create normalizes the motion profile and creates an unpublished bounded job.
# Stop resolution is bypassed only after replacing it with validated immutable snapshots.
data modify storage railway:route_work variant_request.stops set value [1,1]
execute store result score #variant_ok rw.sys run function railway:api/route/create with storage railway:route_work variant_request
function railway:internal/geometry/restore_base
execute unless score #variant_ok rw.sys matches 1 run return 0
execute if score #variant_geometry rw.sys matches 1.. run function railway:internal/routes/mark_path with storage railway:route_work ctx
execute store result storage railway:route_work variant.destination int 1 run scoreboard players get #route_id rw.sys
execute store result storage railway:route_work variant.geometry int 1 run scoreboard players get #variant_geometry rw.sys
return run function railway:internal/routes/reprofile_store with storage railway:route_work variant
