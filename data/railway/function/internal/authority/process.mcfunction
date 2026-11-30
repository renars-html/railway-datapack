$execute unless data storage railway:authority networks.n$(network){state:"ready"} run return 0
$execute store result score #au_profile rw.sys run data get storage railway:authority networks.n$(network).profile
execute unless score #au_profile rw.sys = #base_profile rw.sys run return 0
$execute unless data storage railway:authority networks.n$(network).queue[0] run return 0
$data modify storage railway:authority_work head set from storage railway:authority networks.n$(network).queue[0]
$data modify storage railway:authority_work head.network set value $(network)
return run function railway:internal/authority/process_head with storage railway:authority_work head
