# Retain even an interrupted partial commit; registry disappearance is not clearance.
$data modify storage railway:authority networks.n$(network).clients.c$(train).state set value "suspended"
$data modify storage railway:authority networks.n$(network).clients.c$(train).last_reason set value "unknown_or_retired_train"
function railway:internal/authority/abort_extension with storage railway:authority_work head
return run function railway:internal/authority/pop with storage railway:authority_work head
