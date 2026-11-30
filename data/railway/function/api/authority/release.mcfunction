data modify storage railway:api result set value {ok:0b,error:"Release only an unentered, granted authority; occupied/suspended resources must be retained."}
$data modify storage railway:authority_work raw set value {network:$(network),train:$(train)}
scoreboard players set #au_network rw.sys -1
execute store result score #au_network rw.sys run data get storage railway:authority_work raw.network
execute unless score #au_network rw.sys matches 1..2147483646 run return 0
execute store result storage railway:authority_work ctx.network int 1 run scoreboard players get #au_network rw.sys
scoreboard players set #au_train rw.sys -1
execute store result score #au_train rw.sys run data get storage railway:authority_work raw.train
execute unless score #au_train rw.sys matches 1..2147483646 run return 0
execute store result storage railway:authority_work ctx.train int 1 run scoreboard players get #au_train rw.sys
return run function railway:internal/authority/canonical/release with storage railway:authority_work ctx
