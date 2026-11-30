data modify storage railway:api result set value {ok:0b,error:"Task is not running."}
$execute unless data storage railway:tasks active{task:$(task)} run return 0
$data modify storage railway:tasks tasks.t$(task).cancel_requested set value 1b
data modify storage railway:api result set value {ok:1b}
tellraw @s {"text":"[Railway] Cancellation queued; the train will be held and its original service restored.","color":"yellow"}
return 1
