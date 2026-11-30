scoreboard players set #valid rw.sys 0
$data modify storage railway:tasks tasks.t$(task).report.needs_manual set value 1b
$data modify storage railway:tasks tasks.t$(task).report.physical_cleanup_pending set value 1b
$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
$data modify storage railway:tasks tasks.t$(task).report.error set value "Two-train ownership retained. Restore the original primary/peer UUID members and origin/pose, then use api/task/cleanup. No replacements are spawned."
return 0
