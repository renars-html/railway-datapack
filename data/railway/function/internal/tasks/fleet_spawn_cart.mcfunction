data merge entity @s {NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}
function railway:internal/tasks/fleet_tag with storage railway:fleet_work ctx
$data modify storage railway:scratch ctx set value {id:$(peer)}
function railway:internal/registry/attach with storage railway:scratch ctx
