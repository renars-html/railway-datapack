$data modify storage railway:physical_test start_input set value {train:$(train)}
execute store result score #pt_started rw.sys run function railway:api/test/start with storage railway:physical_test start_input
execute unless score #pt_started rw.sys matches 1 run return 0
return run function railway:internal/tasks/select_physical_suite with storage railway:api result
