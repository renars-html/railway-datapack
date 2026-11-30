$data modify storage railway:authority_work ctx set value {network:$(network),train:$(train)}
function railway:internal/authority/cancel with storage railway:authority_work ctx
return 0
