$execute unless data storage railway:geometry paths.p$(path){state:"ready"} run return 0
$execute store result score #dp_geo_profile rw.sys run data get storage railway:geometry paths.p$(path).metadata.profile
execute unless score #dp_geo_profile rw.sys = #base_profile rw.sys run return 0
return 1
