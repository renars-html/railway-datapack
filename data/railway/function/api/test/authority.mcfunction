$data modify storage railway:authority_test start_input set value {train:$(train)}
# Focused backend scenario: reuse the same safe snapshot/cancel/restore lifecycle.
execute store result score #at_started rw.sys run function railway:api/test/start with storage railway:authority_test start_input
execute unless score #at_started rw.sys matches 1 run return 0
return run function railway:internal/tasks/select_authority_suite with storage railway:api result
