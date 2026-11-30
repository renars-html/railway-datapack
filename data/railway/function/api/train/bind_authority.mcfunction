data modify storage railway:api result set value {ok:0b,error:"A stopped healthy train and compatible physical layout are required."}
$data modify storage railway:scratch request set value {train:$(train)}
scoreboard players set #selected rw.sys 0
execute store result score #selected rw.sys run data get storage railway:scratch request.train 1
execute store result storage railway:scratch ctx.id int 1 run scoreboard players get #selected rw.sys
execute store result score #valid rw.sys run function railway:internal/registry/select with storage railway:scratch ctx
execute unless score #valid rw.sys matches 1 run tellraw @s {"text":"[Railway] Invalid or unknown train ID. Use a positive integer ID printed by train creation.","color":"red"}
execute unless score #valid rw.sys matches 1 run return 0
execute store result score #task_allowed rw.sys run function railway:internal/tasks/guard
execute unless score #task_allowed rw.sys matches 1 run return 0

$data modify storage railway:physical_work request set value {network:$(network)}
scoreboard players set #pa_req rw.sys 0
execute store result score #pa_req rw.sys run data get storage railway:physical_work request.network
execute unless score #pa_req rw.sys matches 1..2147483646 run return 0
execute store result storage railway:scratch ctx.network int 1 run scoreboard players get #pa_req rw.sys
execute store result score #pa_api_bound rw.sys run function railway:internal/physical/bind with storage railway:scratch ctx
execute unless score #pa_api_bound rw.sys matches 1 run data modify storage railway:api result set value {ok:0b,error:"Authority binding refused; any claimed resources remain held for inspection."}
return run scoreboard players get #pa_api_bound rw.sys
