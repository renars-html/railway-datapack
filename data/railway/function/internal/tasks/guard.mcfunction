execute if score #task_action rw.sys matches 1 run return 1
execute unless data storage railway:tasks active run return 1
execute store result score #task_train rw.sys run data get storage railway:tasks active.id
execute unless score #selected rw.sys = #task_train rw.sys run return 1
function railway:internal/tasks/preempt with storage railway:tasks active
return 0
