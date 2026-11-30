$data modify storage railway:routes routes.r$(destination) set from storage railway:routes routes.r$(source)
$data modify storage railway:routes routes.r$(destination).id set value $(destination)
$data modify storage railway:routes routes.r$(destination).dwell set value $(dwell)
$data modify storage railway:routes routes.r$(destination).copied_from set value $(source)
$data modify storage railway:routes routes.r$(destination).cache_reused set value 1b
$data modify storage railway:api result set value {ok:1b,route:$(destination),cache_reused:1b}
execute unless score #api_silent rw.sys matches 1 run tellraw @s [{"text":"[Railway] Service route copied: "},{"type":"nbt","source":"storage","storage":"railway:api","nbt":"result.route"}]
return 1
