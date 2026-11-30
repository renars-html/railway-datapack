scoreboard players set #cm_entered rw.sys 1
data modify storage railway:conflict_work error set value "Conflict compile step did not enter; rejected helper or unknown stage."
return run function railway:internal/conflicts/fail with storage railway:conflicts active_job
