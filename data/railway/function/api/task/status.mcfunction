data modify storage railway:api result set value {ok:0b,error:"Unknown task ID."}
$data modify storage railway:task_work query set value {task:$(task)}
return run function railway:internal/tasks/status with storage railway:task_work query
