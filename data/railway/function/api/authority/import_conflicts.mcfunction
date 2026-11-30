data modify storage railway:api result set value {ok:0b,error:"Empty draft network and a ready current physical conflict map required; no movement layout is enabled by import."}
$data modify storage railway:conflict_work import_raw set value {network:$(network),map:$(map)}
scoreboard players set #cm_network rw.sys 0
scoreboard players set #cm_map rw.sys 0
execute store result score #cm_network rw.sys run data get storage railway:conflict_work import_raw.network
execute store result score #cm_map rw.sys run data get storage railway:conflict_work import_raw.map
execute unless score #cm_network rw.sys matches 1..2147483646 run return 0
execute unless score #cm_map rw.sys matches 1..2147483646 run return 0
execute store result storage railway:conflict_work import_ctx.network int 1 run scoreboard players get #cm_network rw.sys
execute store result storage railway:conflict_work import_ctx.id int 1 run scoreboard players get #cm_map rw.sys
return run function railway:internal/conflicts/import with storage railway:conflict_work import_ctx
