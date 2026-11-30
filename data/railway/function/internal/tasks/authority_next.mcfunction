$execute store result score #at_case rw.sys run data get storage railway:tasks tasks.t$(task).authority_case
scoreboard players add #at_case rw.sys 1
$execute store result storage railway:tasks tasks.t$(task).authority_case int 1 run scoreboard players get #at_case rw.sys
