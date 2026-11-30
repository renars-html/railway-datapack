$data modify storage railway:authority networks.n$(network) set value {id:$(network),state:"draft",kind:"$(kind)",task:$(task),resources:{},resource_ids:[],plans:{},plan_ids:[],clients:{},client_ids:[],queue:[],extensions:[],next_ticket:0}
$execute store result storage railway:authority networks.n$(network).profile int 1 run scoreboard players get #base_profile rw.sys
$data modify storage railway:api result set value {ok:1b,network:$(network)}
return 1
