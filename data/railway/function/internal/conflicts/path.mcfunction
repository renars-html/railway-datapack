scoreboard players set #cm_entered rw.sys 1
execute store result score #cm_pi rw.sys run data get storage railway:conflicts job.path_index
execute if score #cm_pi rw.sys matches 2.. run return run function railway:internal/conflicts/publish with storage railway:conflicts job
$execute if score #cm_pi rw.sys matches 0 run data modify storage railway:conflicts job.path set value $(first)
$execute if score #cm_pi rw.sys matches 1 run data modify storage railway:conflicts job.path set value $(second)
data modify storage railway:conflicts job.edge_index set value 0
data modify storage railway:conflicts job.stage set value "edge"
execute store result score #cm_open_ok rw.sys run function railway:internal/conflicts/open_path with storage railway:conflicts job
execute unless score #cm_open_ok rw.sys matches 1 run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
