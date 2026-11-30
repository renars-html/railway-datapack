$execute unless data storage railway:tasks tasks.t$(task){manual_preempt:1b} run scoreboard players set @s rw.signal 0
$data modify storage railway:scratch ctx set value {id:$(id),route:$(original)}
execute store result score #task_restored rw.sys run function railway:internal/routes/assign with storage railway:scratch ctx
$execute unless score #task_restored rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.needs_manual set value 1b
$execute if data storage railway:tasks tasks.t$(task){original_traffic:0} run function railway:internal/traffic/disable_controller
# Original service/profile is restored with a fresh next-stop cursor; train stays held.
