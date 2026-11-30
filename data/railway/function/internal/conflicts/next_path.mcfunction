data modify storage railway:conflict_work join_point set from storage railway:conflicts job.first_point
execute store result score #cm_closed rw.sys run function railway:internal/conflicts/check_join
execute unless score #cm_closed rw.sys matches 1 run return run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
execute store result score #cm_pi rw.sys run data get storage railway:conflicts job.path_index
scoreboard players add #cm_pi rw.sys 1
execute store result storage railway:conflicts job.path_index int 1 run scoreboard players get #cm_pi rw.sys
data modify storage railway:conflicts job.stage set value "path"
