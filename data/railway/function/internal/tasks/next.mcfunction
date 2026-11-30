$execute store result score #test_stage rw.sys run data get storage railway:tasks tasks.t$(task).report.stage
scoreboard players add #test_stage rw.sys 1
$execute store result storage railway:tasks tasks.t$(task).report.stage int 1 run scoreboard players get #test_stage rw.sys
$data modify storage railway:tasks tasks.t$(task).stage_ticks set value 0
