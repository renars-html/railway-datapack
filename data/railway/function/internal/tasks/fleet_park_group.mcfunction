teleport @s ~ ~ ~
tag @s remove railway.active
scoreboard players set @s rw.auth 0
scoreboard players set @s rw.authhalt 0
scoreboard players set @s rw.authdirty 0
scoreboard players set @s rw.authwait 0
scoreboard players set @s rw.run 0
scoreboard players set @s rw.vel 0
$execute as @e[tag=railway.cart,scores={rw.train=$(id)}] run function railway:internal/tasks/fleet_park_cart
$data modify storage railway:state trains.t$(id).state set value "pooled"
$data remove storage railway:state trains.t$(id).deployment
