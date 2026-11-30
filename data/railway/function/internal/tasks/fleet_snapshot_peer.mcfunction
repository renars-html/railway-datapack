$execute as @e[type=minecraft:marker,tag=railway.active,scores={rw.train=$(peer)}] store result storage railway:tasks tasks.t$(task).fleet.peer_pos int 1 run scoreboard players get @s rw.pos
