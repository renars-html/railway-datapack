$data modify storage railway:authority networks.n$(network).plans.p$(plan) set from storage railway:physical_work draft.plans.p$(plan)
$data modify storage railway:authority networks.n$(network).plan_ids append value $(plan)
