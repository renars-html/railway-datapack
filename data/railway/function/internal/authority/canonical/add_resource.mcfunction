execute store result score #au_access rw.sys run function railway:internal/authority/access with storage railway:authority_work ctx
execute unless score #au_access rw.sys matches 1 run return 0
$execute unless data storage railway:authority_work raw{network:$(network),resource:$(resource),junction:$(junction)} run return 0
return run function railway:internal/authority/add_resource with storage railway:authority_work ctx
