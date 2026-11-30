$data modify storage railway:authority_work ctx set value {network:$(network),train:$(train),resource:$(resource)}
execute store result score #pt_ok rw.sys run function railway:internal/authority/tail_clear with storage railway:authority_work ctx
execute unless score #pt_ok rw.sys matches 1 run function railway:internal/tasks/physical_fail with storage railway:task_work ctx
