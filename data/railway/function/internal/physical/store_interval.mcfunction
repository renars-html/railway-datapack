data modify storage railway:physical_work interval set value {}
$data modify storage railway:physical_work interval.resource set from storage railway:physical_work raw.resources[$(index)]
execute store result storage railway:physical_work interval.start int 1 run scoreboard players get #pl_start rw.sys
execute store result storage railway:physical_work interval.end int 1 run scoreboard players get #pl_end rw.sys
scoreboard players operation #pl_pid rw.sys = #pl_first rw.sys
scoreboard players operation #pl_pid rw.sys += #pl_i rw.sys
execute store result storage railway:physical_work interval.plan int 1 run scoreboard players get #pl_pid rw.sys
scoreboard players add #pl_pid rw.sys 8
execute store result storage railway:physical_work interval.rolling_plan int 1 run scoreboard players get #pl_pid rw.sys
data modify storage railway:physical_work draft.layout.intervals append from storage railway:physical_work interval
