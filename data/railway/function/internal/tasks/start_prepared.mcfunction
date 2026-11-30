execute store result score #task_ready rw.sys run function railway:internal/tasks/preflight with storage railway:task_work ctx
execute unless score #task_ready rw.sys matches 1 run return 0
$data modify storage railway:tasks tasks.t$(task) set value {report:{task:$(task),train:$(id),type:"regression",scope:"full",suite:18,expected_checks:43,expected_reloads:4,reloads_verified:0,state:"running",stage:0,ticks:0,checks:[]},stage_ticks:0,cargo:{},external_block:-1,cancel_requested:0b,manual_preempt:0b}
$data modify storage railway:tasks tasks.t$(task).original_route set value $(original)
$data modify storage railway:tasks tasks.t$(task).original_geometry set value $(geometry)
$execute store result storage railway:tasks tasks.t$(task).original_traffic int 1 run scoreboard players get @s rw.traffic
$data modify storage railway:tasks tasks.t$(task).membership set from storage railway:state trains.t$(id).carts
$data modify storage railway:tasks active set value {task:$(task),id:$(id),geometry:$(geometry),original:$(original)}
$execute as @e[tag=railway.cart,scores={rw.train=$(id)}] run function railway:internal/tasks/snapshot_cart with storage railway:task_work ctx
scoreboard players set #task_action rw.sys 1
scoreboard players set #api_silent rw.sys 1
function railway:internal/movement/control_stop with storage railway:task_work ctx
scoreboard players set #task_action rw.sys 0
scoreboard players set #api_silent rw.sys 0
$data modify storage railway:api result set value {ok:1b,task:$(task)}
tellraw @a [{"text":"[Railway] Automated test started: task "},{"type":"nbt","source":"storage","storage":"railway:api","nbt":"result.task"},{"text":". Includes automatic reload checks; leave the game unpaused. Completion is reported automatically.","color":"yellow"}]
return 1
