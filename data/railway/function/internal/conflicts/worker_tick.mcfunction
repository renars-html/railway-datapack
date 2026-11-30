execute store result score #cm_source_ok rw.sys run function railway:internal/conflicts/source_profile with storage railway:conflicts job
execute unless score #cm_source_ok rw.sys matches 1 run return run function railway:internal/conflicts/fail_profile with storage railway:conflicts active_job
$execute store result score #cm_ticks rw.sys run data get storage railway:conflicts maps.m$(id).ticks
scoreboard players add #cm_ticks rw.sys 1
$execute store result storage railway:conflicts maps.m$(id).ticks int 1 run scoreboard players get #cm_ticks rw.sys
