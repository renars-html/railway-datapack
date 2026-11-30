data modify storage railway:authority_work dispatch set from storage railway:authority active[0]
function railway:internal/authority/process with storage railway:authority_work dispatch
data remove storage railway:authority active[0]
data modify storage railway:authority active append from storage railway:authority_work dispatch
