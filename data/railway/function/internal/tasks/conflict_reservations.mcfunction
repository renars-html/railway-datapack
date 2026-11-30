execute store result score #ct_ok rw.sys run function railway:api/authority/import_conflicts with storage railway:conflict_test network
execute unless score #ct_ok rw.sys matches 1 run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_map_imported"
# A spatial-cell network must never be treated as the older uniform eight-section layout.
$data modify storage railway:physical_work raw set value {network:$(network),path:0,resources:[1,2,3,4,5,6,7,8],first_plan:1,count:20,speed:7.5,decel:2.5}
data modify storage railway:physical_work raw.path set from storage railway:tasks active.geometry
execute store result score #ct_bad rw.sys run function railway:api/authority/compile_loop with storage railway:physical_work raw
execute if score #ct_bad rw.sys matches 1 run return 0
$execute if data storage railway:authority networks.n$(network).layout run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_legacy_motion_layout_refused"
$data modify storage railway:conflict_test plan set value {network:$(network),plan:1,requirements:[{resource:$(shared),setting:-1},{resource:$(first),setting:-1}]}
execute store result score #ct_ok rw.sys run function railway:api/authority/add_plan with storage railway:conflict_test plan
execute unless score #ct_ok rw.sys matches 1 run return 0
$data modify storage railway:conflict_test plan set value {network:$(network),plan:2,requirements:[{resource:$(shared),setting:-1},{resource:$(second),setting:-1}]}
execute store result score #ct_ok rw.sys run function railway:api/authority/add_plan with storage railway:conflict_test plan
execute unless score #ct_ok rw.sys matches 1 run return 0
$data modify storage railway:conflict_test plan set value {network:$(network),plan:3,requirements:[{resource:$(second),setting:-1}]}
execute store result score #ct_ok rw.sys run function railway:api/authority/add_plan with storage railway:conflict_test plan
execute unless score #ct_ok rw.sys matches 1 run return 0
$data modify storage railway:authority_work ctx set value {network:$(network)}
function railway:internal/authority/seal with storage railway:authority_work ctx
$data modify storage railway:authority_work ctx set value {network:$(network),train:2147483644}
execute store result score #ct_ok rw.sys run function railway:internal/authority/register_client with storage railway:authority_work ctx
execute unless score #ct_ok rw.sys matches 1 run return 0
$data modify storage railway:authority_work ctx set value {network:$(network),train:2147483645}
execute store result score #ct_ok rw.sys run function railway:internal/authority/register_client with storage railway:authority_work ctx
execute unless score #ct_ok rw.sys matches 1 run return 0
$data modify storage railway:authority_work ctx set value {network:$(network),train:2147483646}
execute store result score #ct_ok rw.sys run function railway:internal/authority/register_client with storage railway:authority_work ctx
execute unless score #ct_ok rw.sys matches 1 run return 0
$data modify storage railway:conflict_test actor set value {network:$(network),train:2147483644,plan:1,resource:$(shared)}
function railway:api/authority/request with storage railway:conflict_test actor
function railway:internal/authority/process with storage railway:authority_work ctx
execute store result score #ct_ok rw.sys run function railway:api/authority/enter with storage railway:conflict_test actor
execute unless score #ct_ok rw.sys matches 1 run return 0
$data modify storage railway:conflict_test actor set value {network:$(network),train:2147483646,plan:3}
function railway:api/authority/request with storage railway:conflict_test actor
$data modify storage railway:authority_work dispatch set value {network:$(network)}
function railway:internal/authority/process with storage railway:authority_work dispatch
$execute unless data storage railway:authority networks.n$(network).clients.c2147483646{state:"granted"} run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_private_region_independent"
$data modify storage railway:conflict_test actor set value {network:$(network),train:2147483645,plan:2}
function railway:api/authority/request with storage railway:conflict_test actor
function railway:internal/authority/process with storage railway:authority_work dispatch
$execute unless data storage railway:authority networks.n$(network).clients.c2147483645{state:"queued"} run return 0
$execute unless data storage railway:authority networks.n$(network).resources.r$(shared){owner:2147483644,occupied:1} run return 0
$execute unless data storage railway:authority networks.n$(network).resources.r$(second){owner:2147483646,occupied:0} run return 0
$data modify storage railway:conflict_test actor set value {network:$(network),train:2147483644,resource:$(shared)}
execute store result score #ct_bad rw.sys run function railway:api/authority/release with storage railway:conflict_test actor
execute if score #ct_bad rw.sys matches 1 run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_shared_entry_denied_without_partial_claim"
function railway:api/authority/tail_clear with storage railway:conflict_test actor
$execute unless data storage railway:authority networks.n$(network).resources.r$(first){owner:2147483644} run return 0
$data modify storage railway:conflict_test actor set value {network:$(network),train:2147483646}
function railway:api/authority/release with storage railway:conflict_test actor
function railway:internal/authority/process with storage railway:authority_work dispatch
$execute unless data storage railway:authority networks.n$(network).clients.c2147483645{state:"granted"} run return 0
$execute unless data storage railway:authority networks.n$(network).resources.r$(shared){owner:2147483645} run return 0
$data modify storage railway:tasks tasks.t$(task).report.checks append value "conflict_tail_clear_transfers_shared_cell"
return 1
