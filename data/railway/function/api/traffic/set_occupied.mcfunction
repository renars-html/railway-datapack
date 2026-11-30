data modify storage railway:api result set value {ok:0b,error:"Use a ready geometry path, block 0..7 and occupied:0/1; current occupied blocks cannot be externally claimed."}
execute if data storage railway:tasks active run return 0
$data modify storage railway:traffic_work request set value {path:$(path),block:$(block),occupied:$(occupied)}
scoreboard players set #tr_req_path rw.sys 0
scoreboard players set #tr_req_block rw.sys -1
scoreboard players set #tr_req_occupied rw.sys -1
execute store result score #tr_req_path rw.sys run data get storage railway:traffic_work request.path
execute store result score #tr_req_block rw.sys run data get storage railway:traffic_work request.block
execute store result score #tr_req_occupied rw.sys run data get storage railway:traffic_work request.occupied
execute unless score #tr_req_path rw.sys matches 1..2147483646 run return 0
execute unless score #tr_req_block rw.sys matches 0..7 run return 0
execute unless score #tr_req_occupied rw.sys matches 0..1 run return 0
execute store result storage railway:traffic_work request.geometry int 1 run scoreboard players get #tr_req_path rw.sys
# Public operator writes use owner token zero. The runner calls the internal adapter with its task token.
data modify storage railway:traffic_work request.token set value 0
return run function railway:internal/traffic/set_external with storage railway:traffic_work request
