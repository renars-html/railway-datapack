$execute unless data storage railway:authority networks.n$(network){state:"ready"} run return 0
$execute if data storage railway:authority networks.n$(network).clients.c$(train) run return run function railway:internal/authority/client_result with storage railway:authority_work ctx
$execute store result score #au_count rw.sys run data get storage railway:authority networks.n$(network).client_ids
execute unless score #au_count rw.sys matches ..127 run return 0
$data modify storage railway:authority networks.n$(network).clients.c$(train) set value {train:$(train),state:"idle",plan:0,ticket:0}
$data modify storage railway:authority networks.n$(network).client_ids append value $(train)
data modify storage railway:api result set value {ok:1b}
return 1
