$execute unless data storage railway:authority networks.n$(network){state:"ready"} run return 0
$execute store result score #au_profile rw.sys run data get storage railway:authority networks.n$(network).profile
execute unless score #au_profile rw.sys = #base_profile rw.sys run return 0
return 1
