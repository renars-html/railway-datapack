$data modify storage railway:routes jobs.j$(destination).draft.geometry set value $(geometry)
$data modify storage railway:routes jobs.j$(destination).draft.stops set from storage railway:routes routes.r$(source).stops
$data modify storage railway:routes jobs.j$(destination).draft.count set from storage railway:routes routes.r$(source).count
$data modify storage railway:routes jobs.j$(destination).index set from storage railway:routes routes.r$(source).count
$data modify storage railway:routes jobs.j$(destination).draft.copied_from set value $(source)
$data modify storage railway:api result set value {ok:1b,route:$(destination)}
return 1
