execute store result score #cm_ei rw.sys run data get storage railway:conflicts job.edge_index
scoreboard players add #cm_ei rw.sys 1
execute store result storage railway:conflicts job.edge_index int 1 run scoreboard players get #cm_ei rw.sys
data modify storage railway:conflicts job.stage set value "edge"
