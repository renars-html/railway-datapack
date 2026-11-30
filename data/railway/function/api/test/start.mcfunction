data modify storage railway:api result set value {ok:0b,error:"Creative test runner needs one healthy train on a ready compiled-path service (speed at least 7.5), a clear signal, and no other task/compiler. It runs automatic reload checks."}
$data modify storage railway:task_work request set value {train:$(train)}
execute store result score #task_requested rw.sys run function railway:internal/tasks/request with storage railway:task_work request
execute unless score #task_requested rw.sys matches 1 run tellraw @s [{"text":"[Railway] Test not started: ","color":"red"},{"type":"nbt","source":"storage","storage":"railway:api","nbt":"result.error","interpret":false}]
return run scoreboard players get #task_requested rw.sys
