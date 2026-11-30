$execute store result score #cm_links rw.sys run data get storage railway:conflicts job.draft.paths.p$(path).resource_ids
execute unless score #cm_links rw.sys matches 1..64 run return 0
$execute store result score #cm_links rw.sys run data get storage railway:conflicts job.draft.paths.p$(path).edges
$execute store result score #cm_source_links rw.sys run data get storage railway:graph paths.p$(path).edges
execute unless score #cm_links rw.sys = #cm_source_links rw.sys run return 0
return 1
