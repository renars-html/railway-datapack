scoreboard players set #cm_join rw.sys 0
execute store result score #cm_join rw.sys run data get storage railway:conflicts job.previous.x
execute store result score #cm_start rw.sys run data get storage railway:conflict_work join_point.x
scoreboard players operation #cm_join rw.sys -= #cm_start rw.sys
execute unless score #cm_join rw.sys matches -10..10 run return 0
scoreboard players set #cm_join rw.sys 0
execute store result score #cm_join rw.sys run data get storage railway:conflicts job.previous.y
execute store result score #cm_start rw.sys run data get storage railway:conflict_work join_point.y
scoreboard players operation #cm_join rw.sys -= #cm_start rw.sys
execute unless score #cm_join rw.sys matches -10..10 run return 0
scoreboard players set #cm_join rw.sys 0
execute store result score #cm_join rw.sys run data get storage railway:conflicts job.previous.z
execute store result score #cm_start rw.sys run data get storage railway:conflict_work join_point.z
scoreboard players operation #cm_join rw.sys -= #cm_start rw.sys
execute unless score #cm_join rw.sys matches -10..10 run return 0
return 1
