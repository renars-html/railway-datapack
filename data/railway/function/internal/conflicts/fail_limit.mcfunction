scoreboard players set #cm_entered rw.sys 1
data modify storage railway:conflict_work error set value "Conflict map exceeds 64 cells or 8192 cell visits."
return run function railway:internal/conflicts/fail with storage railway:conflicts active_job
