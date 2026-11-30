data modify storage railway:api result set value {ok:0b,error:"Creative Overworld; unassigned healthy train; ready v2 authority with recorded fixture origin; section 0..7. At most two controllers."}
execute unless entity @s[type=minecraft:player,gamemode=creative] run return 0
execute unless dimension minecraft:overworld run return 0
$data modify storage railway:deploy raw set value {train:$(train),network:$(network),section:$(section)}
scoreboard players set #selected rw.sys 0
scoreboard players set #dp_network rw.sys 0
scoreboard players set #dp_section rw.sys -1
execute store result score #selected rw.sys run data get storage railway:deploy raw.train
execute store result score #dp_network rw.sys run data get storage railway:deploy raw.network
execute store result score #dp_section rw.sys run data get storage railway:deploy raw.section
execute unless score #selected rw.sys matches 1..2147483646 run return 0
execute unless score #dp_network rw.sys matches 1..2147483646 run return 0
execute unless score #dp_section rw.sys matches 0..7 run return 0
execute store result storage railway:deploy ctx.id int 1 run scoreboard players get #selected rw.sys
execute store result storage railway:deploy ctx.network int 1 run scoreboard players get #dp_network rw.sys
execute store result storage railway:deploy ctx.section int 1 run scoreboard players get #dp_section rw.sys
execute store result score #dp_allowed rw.sys run function railway:internal/tasks/guard
execute unless score #dp_allowed rw.sys matches 1 run return 0
execute store result score #dp_api_done rw.sys run function railway:internal/physical/deploy with storage railway:deploy ctx
execute unless score #dp_api_done rw.sys matches 1 run data modify storage railway:api result set value {ok:0b,error:"Deployment refused. A placing journal, if present, retains its grant for repair."}
execute unless score #dp_api_done rw.sys matches 1 if data storage railway:deploy status run data modify storage railway:api result.deployment set from storage railway:deploy status
return run scoreboard players get #dp_api_done rw.sys
