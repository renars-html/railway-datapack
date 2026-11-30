$execute unless data storage railway:traffic paths.p$(geometry){state:"ready"} run return 0
$execute store result score #tr_profile rw.sys run data get storage railway:traffic paths.p$(geometry).profile
execute unless score #tr_profile rw.sys = #base_profile rw.sys run return 0
return 1
