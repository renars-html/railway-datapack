# Only clear this task's synthetic occupancy, never another operator's state.
$execute unless data storage railway:traffic paths.p$(geometry).blocks.b$(block){external_owner:$(task)} run return 0
$data modify storage railway:traffic_work request set value {geometry:$(geometry),block:$(block),occupied:0,token:$(task)}
function railway:internal/traffic/set_external with storage railway:traffic_work request
$data modify storage railway:tasks tasks.t$(task).external_block set value -1
