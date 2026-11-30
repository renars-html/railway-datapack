$data modify storage railway:conflicts job.draft.resources.r$(resource) set value {id:$(resource),x:$(x),y:$(y),z:$(z),paths:{}}
$data modify storage railway:conflicts job.draft.resource_ids append value $(resource)
