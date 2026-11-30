$data modify storage railway:conflicts maps.m$(id) set value {id:$(id),state:"compiling",version:1,first:$(first),second:$(second),graph:$(graph),tile:$(tile),padding:8000,processed:0,ticks:0}
$execute store result storage railway:conflicts maps.m$(id).profile int 1 run scoreboard players get #base_profile rw.sys
$data modify storage railway:conflicts active_job set value {id:$(id)}
$data modify storage railway:conflicts job set value {id:$(id),first:$(first),second:$(second),graph:$(graph),tile:$(tile),stage:"path",path_index:0,edge_index:0,segment_index:0,processed:0,resources:0,draft:{cells:{},resources:{},resource_ids:[],paths:{}}}
execute store result storage railway:conflicts job.profile int 1 run scoreboard players get #base_profile rw.sys
$data modify storage railway:api result set value {ok:1b,map:$(id),state:"compiling",cached:0b,created:1b}
$execute unless score #api_silent rw.sys matches 1 run tellraw @s {"text":"[Railway] Physical conflict map $(id) queued; bounded and reload-resumable.","color":"aqua"}
return 1
