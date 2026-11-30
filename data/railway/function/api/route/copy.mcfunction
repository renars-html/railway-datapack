data modify storage railway:api result set value {ok:0b,error:"Use a ready service route and dwell 1..12000."}
$data modify storage railway:route_work copy set value {source:$(route),dwell:$(dwell)}
scoreboard players set #copy_dwell rw.sys 0
execute store result score #copy_dwell rw.sys run data get storage railway:route_work copy.dwell
execute unless score #copy_dwell rw.sys matches 1..12000 run return 0
execute store result storage railway:route_work copy.dwell int 1 run scoreboard players get #copy_dwell rw.sys
return run function railway:internal/routes/copy with storage railway:route_work copy
