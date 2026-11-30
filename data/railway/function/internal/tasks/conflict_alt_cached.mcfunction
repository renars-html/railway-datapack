$execute unless data storage railway:geometry paths.p$(path){state:"ready"} run return 0
$execute store result score #ct_alt_profile rw.sys run data get storage railway:geometry paths.p$(path).metadata.profile
execute unless score #ct_alt_profile rw.sys = #base_profile rw.sys run return 0
data modify storage railway:conflict_test cached_alt set value 1b
function railway:internal/tasks/conflict_store_alt with storage railway:conflict_test ctx
return 1
