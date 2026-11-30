$data modify storage railway:tasks tasks.t$(task).cancel_requested set value 1b
$data modify storage railway:tasks tasks.t$(task).manual_preempt set value 1b
tellraw @s {"text":"[Railway] Test cancelled by manual input. Stop commands apply immediately; retry other edits after the cancellation report.","color":"yellow"}
