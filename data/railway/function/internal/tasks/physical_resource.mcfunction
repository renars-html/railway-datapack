$data modify storage railway:authority_work ctx set value {network:$(network),resource:$(resource),junction:0}
function railway:internal/authority/add_resource with storage railway:authority_work ctx
