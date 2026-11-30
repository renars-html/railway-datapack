data modify storage railway:api result set value {ok:0b,error:"Draft network with resources and plans; at most 16 scheduled networks."}
$data modify storage railway:authority_work raw set value {network:$(network)}
scoreboard players set #au_network rw.sys -1
execute store result score #au_network rw.sys run data get storage railway:authority_work raw.network
execute unless score #au_network rw.sys matches 1..2147483646 run return 0
execute store result storage railway:authority_work ctx.network int 1 run scoreboard players get #au_network rw.sys
return run function railway:internal/authority/canonical/seal with storage railway:authority_work ctx
