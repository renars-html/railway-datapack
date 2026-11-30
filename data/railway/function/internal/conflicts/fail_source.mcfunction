scoreboard players set #cm_entered rw.sys 1
data modify storage railway:conflict_work error set value "Invalid, missing or oversized source segment."
return run function railway:internal/conflicts/fail with storage railway:conflicts active_job
