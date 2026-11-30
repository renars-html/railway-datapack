data modify storage railway:physical_work req set value {setting:-1}
$data modify storage railway:physical_work req.resource set from storage railway:physical_work raw.resources[$(resource_index)]
$data modify storage railway:physical_work draft.plans.p$(plan).requirements append from storage railway:physical_work req
$data modify storage railway:physical_work item set value {plan:$(plan)}
data modify storage railway:physical_work item.resource set from storage railway:physical_work req.resource
function railway:internal/physical/window_flag with storage railway:physical_work item
