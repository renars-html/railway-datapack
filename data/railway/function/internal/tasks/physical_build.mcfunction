data modify storage railway:authority_work create set value {kind:"test"}
$data modify storage railway:authority_work create.task set value $(task)
function railway:internal/authority/create with storage railway:authority_work create
$execute store result storage railway:tasks tasks.t$(task).authority_network int 1 run scoreboard players get #au_id rw.sys
$data modify storage railway:physical_test ctx set value {task:$(task),id:$(id),path:$(geometry)}
execute store result storage railway:physical_test ctx.network int 1 run scoreboard players get #au_id rw.sys
scoreboard players set #pt_resource rw.sys 1
function railway:internal/tasks/physical_resources
function railway:internal/tasks/physical_compile with storage railway:physical_test ctx
