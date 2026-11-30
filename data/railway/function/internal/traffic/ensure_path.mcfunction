$execute if data storage railway:traffic paths.p$(geometry){state:"ready"} run return 1
$execute unless data storage railway:geometry paths.p$(geometry){state:"ready"} run return 0
$data modify storage railway:traffic paths.p$(geometry) set value {state:"compiling",geometry:$(geometry),blocks:{}}
$execute store result score #tr_length rw.sys run data get storage railway:geometry paths.p$(geometry).metadata.fine_length
$data modify storage railway:traffic paths.p$(geometry).profile set from storage railway:geometry paths.p$(geometry).metadata.profile
$data modify storage railway:traffic_work ctx.geometry set value $(geometry)
scoreboard players set #tr_i rw.sys 0
function railway:internal/traffic/compile_block with storage railway:traffic_work ctx
$data modify storage railway:traffic paths.p$(geometry).state set value "ready"
return 1
