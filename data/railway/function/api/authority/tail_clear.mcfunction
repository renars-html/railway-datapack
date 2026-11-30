data modify storage railway:api result set value {ok:0b,error:"Granted owner and matching resource required. Suspended ownership cannot move or release."}
$data modify storage railway:authority_work raw set value {network:$(network),train:$(train),resource:$(resource)}
scoreboard players set #au_network rw.sys -1
execute store result score #au_network rw.sys run data get storage railway:authority_work raw.network
execute unless score #au_network rw.sys matches 1..2147483646 run return 0
execute store result storage railway:authority_work ctx.network int 1 run scoreboard players get #au_network rw.sys
scoreboard players set #au_train rw.sys -1
execute store result score #au_train rw.sys run data get storage railway:authority_work raw.train
execute unless score #au_train rw.sys matches 1..2147483646 run return 0
execute store result storage railway:authority_work ctx.train int 1 run scoreboard players get #au_train rw.sys
scoreboard players set #au_resource rw.sys -1
execute store result score #au_resource rw.sys run data get storage railway:authority_work raw.resource
execute unless score #au_resource rw.sys matches 1..64 run return 0
execute store result storage railway:authority_work ctx.resource int 1 run scoreboard players get #au_resource rw.sys
return run function railway:internal/authority/canonical/tail_clear with storage railway:authority_work ctx
