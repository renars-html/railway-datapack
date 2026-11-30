data modify storage railway:api result set value {ok:0b,error:"Draft network; resource 1..64, junction 0/1."}
$data modify storage railway:authority_work raw set value {network:$(network),resource:$(resource),junction:$(junction)}
scoreboard players set #au_network rw.sys -1
execute store result score #au_network rw.sys run data get storage railway:authority_work raw.network
execute unless score #au_network rw.sys matches 1..2147483646 run return 0
execute store result storage railway:authority_work ctx.network int 1 run scoreboard players get #au_network rw.sys
scoreboard players set #au_resource rw.sys -1
execute store result score #au_resource rw.sys run data get storage railway:authority_work raw.resource
execute unless score #au_resource rw.sys matches 1..64 run return 0
execute store result storage railway:authority_work ctx.resource int 1 run scoreboard players get #au_resource rw.sys
scoreboard players set #au_junction rw.sys -1
execute store result score #au_junction rw.sys run data get storage railway:authority_work raw.junction
execute unless score #au_junction rw.sys matches 0..1 run return 0
execute store result storage railway:authority_work ctx.junction int 1 run scoreboard players get #au_junction rw.sys
return run function railway:internal/authority/canonical/add_resource with storage railway:authority_work ctx
