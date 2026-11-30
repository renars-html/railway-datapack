$execute unless data storage railway:tasks tasks.t$(task) run return 0
$data modify storage railway:api result set from storage railway:tasks tasks.t$(task).report
$execute store result storage railway:api result.checks_passed int 1 run data get storage railway:tasks tasks.t$(task).report.checks
data modify storage railway:api result.ok set value 1b
tellraw @s [{"text":"[Railway] Test report: "},{"type":"nbt","source":"storage","storage":"railway:api","nbt":"result","interpret":false}]
return 1
