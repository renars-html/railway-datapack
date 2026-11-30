$data modify storage railway:authority_work ids set from storage railway:authority networks.n$(network).resource_ids
$data modify storage railway:authority_work scan set value {network:$(network),train:$(train)}
scoreboard players set #au_owned rw.sys 0
scoreboard players set #au_occupied rw.sys 0
scoreboard players set #au_i rw.sys 0
execute store result score #au_count rw.sys run data get storage railway:authority_work ids
function railway:internal/authority/count_step
