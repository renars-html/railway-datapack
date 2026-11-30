scoreboard players set #cm_entered rw.sys 1
execute store result score #cm_si rw.sys run data get storage railway:conflicts job.segment_index
execute store result score #cm_sc rw.sys run data get storage railway:conflicts job.segment_count
execute if score #cm_si rw.sys >= #cm_sc rw.sys run return run function railway:internal/conflicts/next_edge
$data modify storage railway:conflict_work segment set from storage railway:edge_geometry graphs.g$(graph).edges.e$(edge).segments[$(segment_index)]
execute store result score #cm_box_ok rw.sys run function railway:internal/conflicts/box with storage railway:conflicts job
execute unless score #cm_box_ok rw.sys matches 1 run return run function railway:internal/conflicts/fail_source with storage railway:conflicts active_job
data modify storage railway:conflicts job.stage set value "cells"
