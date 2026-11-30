$data modify storage railway:tasks tasks.t$(task).report.suspension_reason set value "Controller unavailable; ownership retained. Restore it and cancel the task for cleanup."
$data modify storage railway:tasks tasks.t$(task).report.state set value "suspended"
# Keep the journal/lease; never invent a replacement or release uncertain occupancy.
