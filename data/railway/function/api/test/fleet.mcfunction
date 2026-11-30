$data modify storage railway:fleet_work start set value {train:$(train)}
execute store result score #ft_started rw.sys run function railway:api/test/start with storage railway:fleet_work start
execute unless score #ft_started rw.sys matches 1 run return 0
return run function railway:internal/tasks/select_fleet_suite with storage railway:api result
