$data modify storage railway:authority_work item set from storage railway:authority_work requirements[$(index)]
$data modify storage railway:authority_work item.network set value $(network)
$data modify storage railway:authority_work item.train set value $(train)
