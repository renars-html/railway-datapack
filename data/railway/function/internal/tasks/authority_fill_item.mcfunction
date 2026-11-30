$data modify storage railway:authority_work ctx set value {network:$(network),train:$(train)}
function railway:internal/authority/register_client with storage railway:authority_work ctx
$data modify storage railway:authority_test input set value {network:$(network),train:$(train),plan:3}
execute store result score #at_result rw.sys run function railway:api/authority/request with storage railway:authority_test input
execute if score #at_fill rw.sys matches ..31 unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
execute if score #at_fill rw.sys matches 32 unless score #at_result rw.sys matches 0 run scoreboard players set #at_valid rw.sys 0
