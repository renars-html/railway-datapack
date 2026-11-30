data modify storage railway:api result set value {ok:0b,error:"Draft network; unique plan 1..32, 1..16 unique resource/setting requirements, ending in a track exit. Track setting -1, junction 0/1."}
$data modify storage railway:authority_work plan_raw set value {network:$(network),plan:$(plan),requirements:$(requirements)}
scoreboard players set #au_network rw.sys 0
scoreboard players set #au_plan rw.sys 0
execute store result score #au_network rw.sys run data get storage railway:authority_work plan_raw.network
execute store result score #au_plan rw.sys run data get storage railway:authority_work plan_raw.plan
execute unless score #au_network rw.sys matches 1..2147483646 run return 0
execute unless score #au_plan rw.sys matches 1..32 run return 0
execute store result storage railway:authority_work ctx.network int 1 run scoreboard players get #au_network rw.sys
execute store result storage railway:authority_work ctx.plan int 1 run scoreboard players get #au_plan rw.sys
return run function railway:internal/authority/add_plan with storage railway:authority_work ctx
