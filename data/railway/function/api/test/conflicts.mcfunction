data modify storage railway:api result set value {ok:0b,error:"Conflict compiler must be idle before starting its regression."}
execute if data storage railway:conflicts active_job run return 0
$data modify storage railway:conflict_test start set value {train:$(train)}
execute store result score #ct_started rw.sys run function railway:api/test/start with storage railway:conflict_test start
execute unless score #ct_started rw.sys matches 1 run return 0
return run function railway:internal/tasks/select_conflict_suite with storage railway:api result
