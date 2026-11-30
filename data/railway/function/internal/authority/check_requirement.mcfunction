$execute unless data storage railway:authority_work item{resource:$(resource),setting:$(setting)} run scoreboard players set #au_valid rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r$(resource) run return run scoreboard players set #au_valid rw.sys 0
$execute if data storage railway:authority_work seen.r$(resource) run scoreboard players set #au_valid rw.sys 0
$data modify storage railway:authority_work seen.r$(resource) set value 1b
$execute store result score #au_last_junction rw.sys run data get storage railway:authority networks.n$(network).resources.r$(resource).junction
execute if score #au_last_junction rw.sys matches 0 unless score #au_setting rw.sys matches -1 run scoreboard players set #au_valid rw.sys 0
execute if score #au_last_junction rw.sys matches 1 unless score #au_setting rw.sys matches 0..1 run scoreboard players set #au_valid rw.sys 0
