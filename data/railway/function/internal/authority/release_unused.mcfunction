execute store result score #au_ready rw.sys run function railway:internal/authority/ready with storage railway:authority_work ctx
execute unless score #au_ready rw.sys matches 1 run return 0
$execute unless data storage railway:authority networks.n$(network).clients.c$(train){state:"granted"} run return 0
$execute if data storage railway:authority networks.n$(network).clients.c$(train).pending run return 0
$execute unless data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(train),occupied:0} run return 0
$data modify storage railway:authority_work unused set value {network:$(network),train:$(train),resource:$(resource)}
$data modify storage railway:authority_work unused.plan set from storage railway:authority networks.n$(network).clients.c$(train).plan
execute store result score #au_unused_valid rw.sys run function railway:internal/authority/check_unused with storage railway:authority_work unused
execute unless score #au_unused_valid rw.sys matches 1 run return 0
$data modify storage railway:authority networks.n$(network).resources.r$(resource).owner set value 0
$data modify storage railway:authority networks.n$(network).resources.r$(resource).setting set value -1
function railway:internal/authority/count_owned with storage railway:authority_work ctx
execute if score #au_owned rw.sys matches 0 run function railway:internal/authority/idle with storage railway:authority_work ctx
data modify storage railway:api result set value {ok:1b}
return 1
