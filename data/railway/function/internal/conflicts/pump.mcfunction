execute unless data storage railway:conflicts active_job run return 1
execute unless score #cm_budget rw.sys matches 1.. run return 1
scoreboard players remove #cm_budget rw.sys 1
scoreboard players set #cm_entered rw.sys 0
function railway:internal/conflicts/step with storage railway:conflicts active_job
execute if data storage railway:conflicts active_job unless score #cm_entered rw.sys matches 1 run function railway:internal/conflicts/fail_missing with storage railway:conflicts active_job
return run function railway:internal/conflicts/pump
