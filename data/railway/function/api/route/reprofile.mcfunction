data modify storage railway:api result set value {ok:0b,error:"Ready current source route; speed .05..20, rates 2..5 rounded to .5, dwell 1..12000; no active compile job."}
$data modify storage railway:route_work variant_request set value {source:$(route),speed:$(speed),accel:$(accel),decel:$(decel),dwell:$(dwell)}
scoreboard players set #variant_source rw.sys 0
execute store result score #variant_source rw.sys run data get storage railway:route_work variant_request.source
execute unless score #variant_source rw.sys matches 1..2147483646 run return 0
execute store result storage railway:route_work variant.source int 1 run scoreboard players get #variant_source rw.sys
return run function railway:internal/routes/reprofile with storage railway:route_work variant
