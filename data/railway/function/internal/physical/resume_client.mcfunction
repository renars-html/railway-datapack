$data modify storage railway:authority_work ctx set value {network:$(network),train:$(train)}
$execute if data storage railway:authority networks.n$(network).clients.c$(train){state:"suspended"} run function railway:internal/authority/resume with storage railway:authority_work ctx
execute store result storage railway:authority_work ctx.plan int 1 run scoreboard players get #pa_desired rw.sys
$execute if data storage railway:authority networks.n$(network).clients.c$(train){state:"idle"} run function railway:internal/authority/request with storage railway:authority_work ctx
$execute if data storage railway:authority networks.n$(network).clients.c$(train){state:"granted"} run function railway:internal/authority/extend with storage railway:authority_work ctx
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
