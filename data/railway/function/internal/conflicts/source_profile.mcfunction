$execute unless data storage railway:edge_geometry graphs.g$(graph).profile run return 0
$execute store result score #cm_source_profile rw.sys run data get storage railway:edge_geometry graphs.g$(graph).profile
execute unless score #cm_source_profile rw.sys = #base_profile rw.sys run return 0
return 1
