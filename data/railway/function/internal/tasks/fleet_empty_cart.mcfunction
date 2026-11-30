execute unless entity @s[type=minecraft:minecart,tag=railway.fleet_test] run scoreboard players set #ft_empty rw.sys 0
$execute unless score @s rw.task matches $(task) run scoreboard players set #ft_empty rw.sys 0
execute if data entity @s Items run scoreboard players set #ft_empty rw.sys 0
execute on passengers run scoreboard players set #ft_empty rw.sys 0
scoreboard players add #ft_empty_count rw.sys 1
