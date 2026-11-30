data modify storage railway:api result set value {ok:0b,error:"Finished physical task with pending cleanup and a repaired, loaded train required; no other task may be running."}
execute if data storage railway:tasks active run return 0
$data modify storage railway:physical_test query set value {task:$(task)}
return run function railway:internal/tasks/physical_cleanup_prepare with storage railway:physical_test query
