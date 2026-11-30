$data modify storage railway:physical_test peer set value {network:$(network),plan:17,requirements:[{resource:0,setting:-1}]}
$data modify storage railway:physical_test peer.requirements[0].resource set from storage railway:authority networks.n$(network).layout.intervals[$(index)].resource
execute store result score #pt_ok rw.sys run function railway:api/authority/add_plan with storage railway:physical_test peer
execute unless score #pt_ok rw.sys matches 1 run return run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
$data modify storage railway:authority_work ctx set value {network:$(network)}
function railway:internal/authority/seal with storage railway:authority_work ctx
$execute store result score #pt_stop rw.sys run data get storage railway:authority networks.n$(network).layout.intervals[$(index)].start
scoreboard players remove #pt_stop rw.sys 8000
scoreboard players operation #pt_stop rw.sys %= #pt_length rw.sys
execute if score #pt_stop rw.sys matches ..-1 run scoreboard players operation #pt_stop rw.sys += #pt_length rw.sys
$execute store result storage railway:tasks tasks.t$(task).physical_stop int 1 run scoreboard players get #pt_stop rw.sys
$data modify storage railway:tasks tasks.t$(task).physical_resource set from storage railway:physical_test peer.requirements[0].resource
scoreboard players set #pt_peer rw.sys 2147483646
$scoreboard players set #pt_real rw.sys $(id)
execute if score #pt_real rw.sys = #pt_peer rw.sys run scoreboard players remove #pt_peer rw.sys 1
$execute store result storage railway:tasks tasks.t$(task).physical_peer int 1 run scoreboard players get #pt_peer rw.sys
execute store result storage railway:physical_test ctx.peer int 1 run scoreboard players get #pt_peer rw.sys
function railway:internal/tasks/physical_claim_peer with storage railway:physical_test ctx
