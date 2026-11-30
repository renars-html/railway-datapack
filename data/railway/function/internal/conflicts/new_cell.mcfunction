execute store result score #cm_rc rw.sys run data get storage railway:conflicts job.resources
execute if score #cm_rc rw.sys matches 64.. run return run function railway:internal/conflicts/fail_limit with storage railway:conflicts active_job
scoreboard players add #cm_rc rw.sys 1
execute store result storage railway:conflicts job.resources int 1 run scoreboard players get #cm_rc rw.sys
$execute store result storage railway:conflicts job.draft.cells.x$(x)y$(y)z$(z) int 1 run scoreboard players get #cm_rc rw.sys
$data modify storage railway:conflict_work cell set value {x:$(x),y:$(y),z:$(z)}
execute store result storage railway:conflict_work cell.resource int 1 run scoreboard players get #cm_rc rw.sys
function railway:internal/conflicts/store_cell with storage railway:conflict_work cell
