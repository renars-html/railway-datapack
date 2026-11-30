$execute unless data storage railway:conflict_work import_raw{network:$(network),map:$(id)} run return 0
$data modify storage railway:authority_work ctx set value {network:$(network)}
execute store result score #cm_allowed rw.sys run function railway:internal/authority/access with storage railway:authority_work ctx
execute unless score #cm_allowed rw.sys matches 1 run return 0
$execute unless data storage railway:authority networks.n$(network){state:"draft"} run return 0
$execute if data storage railway:authority networks.n$(network).layout run return 0
$execute if data storage railway:authority networks.n$(network).conflicts run return 0
$execute store result score #cm_existing rw.sys run data get storage railway:authority networks.n$(network).resource_ids
execute unless score #cm_existing rw.sys matches 0 run return 0
$execute store result score #cm_existing rw.sys run data get storage railway:authority networks.n$(network).plan_ids
execute unless score #cm_existing rw.sys matches 0 run return 0
$execute unless data storage railway:conflicts maps.m$(id){state:"ready",version:1,padding:8000} run return 0
$execute store result score #cm_profile rw.sys run data get storage railway:conflicts maps.m$(id).profile
execute unless score #cm_profile rw.sys = #base_profile rw.sys run return 0
$execute store result score #cm_profile rw.sys run data get storage railway:authority networks.n$(network).profile
execute unless score #cm_profile rw.sys = #base_profile rw.sys run return 0
$execute store result score #cm_rc rw.sys run data get storage railway:conflicts maps.m$(id).resource_count
execute unless score #cm_rc rw.sys matches 1..64 run return 0
data modify storage railway:conflict_work import_resources set value {}
scoreboard players set #cm_ii rw.sys 0
execute store result score #cm_import_ok rw.sys run function railway:internal/conflicts/import_step with storage railway:conflict_work import_ctx
execute unless score #cm_import_ok rw.sys matches 1 run return 0
$data modify storage railway:authority networks.n$(network).resources set from storage railway:conflict_work import_resources
$data modify storage railway:authority networks.n$(network).resource_ids set from storage railway:conflicts maps.m$(id).resource_ids
$data modify storage railway:authority networks.n$(network).conflicts set value {map:$(id),kind:"spatial_cells"}
$data modify storage railway:api result set value {ok:1b,map:$(id),network:$(network)}
return 1
