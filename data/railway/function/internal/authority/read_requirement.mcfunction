$data modify storage railway:authority_work item set from storage railway:authority_work plan_raw.requirements[$(index)]
$data modify storage railway:authority_work item.network set value $(network)
scoreboard players set #au_resource rw.sys -1
scoreboard players set #au_setting rw.sys -2
execute store result score #au_resource rw.sys run data get storage railway:authority_work item.resource
execute store result score #au_setting rw.sys run data get storage railway:authority_work item.setting
execute unless score #au_resource rw.sys matches 1..64 run return run scoreboard players set #au_valid rw.sys 0
execute unless score #au_setting rw.sys matches -1..1 run return run scoreboard players set #au_valid rw.sys 0
execute store result storage railway:authority_work check.resource int 1 run scoreboard players get #au_resource rw.sys
execute store result storage railway:authority_work check.setting int 1 run scoreboard players get #au_setting rw.sys
function railway:internal/authority/check_requirement with storage railway:authority_work check
