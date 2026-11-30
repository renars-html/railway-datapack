# Overrides never steal resources or free uncertain occupied track.
scoreboard players set @s rw.authdirty 1
scoreboard players operation @s rw.authpos = @s rw.pos
scoreboard players set #pa_available rw.sys -1
scoreboard players set #pa_ready rw.sys 1
return 1
