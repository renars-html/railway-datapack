$execute store result score #reload_verified rw.sys run data get storage railway:tasks tasks.t$(task).report.reloads_verified
scoreboard players add #reload_verified rw.sys 1
$execute store result storage railway:tasks tasks.t$(task).report.reloads_verified int 1 run scoreboard players get #reload_verified rw.sys
