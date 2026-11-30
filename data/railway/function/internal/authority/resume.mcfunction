execute store result score #au_ready rw.sys run function railway:internal/authority/ready with storage railway:authority_work ctx
execute unless score #au_ready rw.sys matches 1 run return 0
$execute unless data storage railway:authority networks.n$(network).clients.c$(train){state:"suspended"} run return 0
function railway:internal/authority/count_owned with storage railway:authority_work ctx
$execute if score #au_owned rw.sys matches 0 unless data storage railway:authority networks.n$(network).clients.c$(train).pending run function railway:internal/authority/idle with storage railway:authority_work ctx
$execute if score #au_owned rw.sys matches 1.. run data modify storage railway:authority networks.n$(network).clients.c$(train).state set value "granted"
$execute if data storage railway:authority networks.n$(network).clients.c$(train).pending run data modify storage railway:authority networks.n$(network).clients.c$(train).state set value "granted"
data modify storage railway:api result set value {ok:1b}
return 1
