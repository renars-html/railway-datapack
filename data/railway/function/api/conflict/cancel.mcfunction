data modify storage railway:api result set value {ok:0b,error:"Use a positive integer conflict map ID."}
$data modify storage railway:conflict_work query_raw set value {id:$(map)}
scoreboard players set #cm_query rw.sys 0
execute store result score #cm_query rw.sys run data get storage railway:conflict_work query_raw.id
execute unless score #cm_query rw.sys matches 1..2147483646 run return 0
execute store result storage railway:conflict_work query.id int 1 run scoreboard players get #cm_query rw.sys
return run function railway:internal/conflicts/cancel_query with storage railway:conflict_work query
