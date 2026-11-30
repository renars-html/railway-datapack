$execute if data storage railway:authority networks.n$(network).clients.c$(train).pending run return 0
$execute unless data storage railway:authority networks.n$(network).clients.c$(train){state:"granted"} run return 0
function railway:internal/authority/count_owned with storage railway:authority_work ctx
execute unless score #au_occupied rw.sys matches 0 run return 0
scoreboard players set #au_i rw.sys 0
function railway:internal/authority/release_step
function railway:internal/authority/idle with storage railway:authority_work ctx
data modify storage railway:api result set value {ok:1b}
return 1
