execute unless score #test_mod rw.sys matches 0 run return 1
execute store result score #ft_pose rw.sys run function railway:internal/physical/validate_pose
execute unless score #ft_pose rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
scoreboard players set #ft_empty rw.sys 1
$execute as @e[tag=railway.cart,scores={rw.train=$(id)}] if data entity @s Items run scoreboard players set #ft_empty rw.sys 0
execute unless score #ft_empty rw.sys matches 1 run return run function railway:internal/tasks/fleet_fail with storage railway:task_work ctx
