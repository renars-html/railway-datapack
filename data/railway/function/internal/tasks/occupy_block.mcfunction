$execute unless data storage railway:traffic paths.p$(geometry).blocks.b$(block){owner:0,external:0} run return 0
$data modify storage railway:traffic_work request set value {geometry:$(geometry),block:$(block),occupied:1,token:$(task)}
execute store result score #task_ready rw.sys run function railway:internal/traffic/set_external with storage railway:traffic_work request
execute unless score #task_ready rw.sys matches 1 run return 0
$data modify storage railway:tasks tasks.t$(task).external_block set value $(block)
return 1
