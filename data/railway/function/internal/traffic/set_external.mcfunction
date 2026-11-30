$execute unless data storage railway:traffic paths.p$(geometry){state:"ready"} run return 0
$execute store result score #tr_external_owner rw.sys run data get storage railway:traffic paths.p$(geometry).blocks.b$(block).external_owner
$scoreboard players set #tr_requested_token rw.sys $(token)
$scoreboard players set #tr_requested_occupied rw.sys $(occupied)
execute unless score #tr_external_owner rw.sys = #tr_requested_token rw.sys if score #tr_external_owner rw.sys matches 1.. run return 0
$execute if score #tr_requested_occupied rw.sys matches 1 unless data storage railway:traffic paths.p$(geometry).blocks.b$(block){owner:0} run return 0
$data modify storage railway:traffic paths.p$(geometry).blocks.b$(block).external set value $(occupied)
$data modify storage railway:traffic paths.p$(geometry).blocks.b$(block).external_owner set value $(token)
$execute if score #tr_requested_occupied rw.sys matches 0 run data modify storage railway:traffic paths.p$(geometry).blocks.b$(block).external_owner set value 0
data modify storage railway:api result set value {ok:1b}
return 1
