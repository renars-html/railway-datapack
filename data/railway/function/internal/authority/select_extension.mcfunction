$data modify storage railway:authority_work head set from storage railway:authority networks.n$(network).extensions[0]
$data modify storage railway:authority_work head.network set value $(network)
data modify storage railway:authority_work head.kind set value "extend"
return run function railway:internal/authority/process_head with storage railway:authority_work head
