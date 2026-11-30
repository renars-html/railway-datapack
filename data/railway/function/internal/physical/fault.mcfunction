scoreboard players set #valid rw.sys 0
scoreboard players set @s rw.run 0
scoreboard players set @s rw.vel 0
scoreboard players set @s rw.auto 0
$execute unless data storage railway:state trains.t$(id){last_fault:"physical_authority_not_ready"} run tellraw @a[distance=..64] {"text":"[Railway] Physical authority held: layout, profile, origin or occupied-track ownership is not ready.","color":"red"}
$data modify storage railway:state trains.t$(id).state set value "faulted"
$data modify storage railway:state trains.t$(id).last_fault set value "physical_authority_not_ready"
