$data modify storage railway:conflict_work join_point set value {x:$(ax),y:$(ay),z:$(az)}
execute if data storage railway:conflicts job.previous store result score #cm_join_ok rw.sys run function railway:internal/conflicts/check_join
execute if data storage railway:conflicts job.previous unless score #cm_join_ok rw.sys matches 1 run return 0
execute unless data storage railway:conflicts job.first_point run data modify storage railway:conflicts job.first_point set from storage railway:conflict_work join_point
data modify storage railway:conflicts job.previous set from storage railway:conflict_work endpoint
return 1
