data modify storage railway:conflict_work canonical set value {}
scoreboard players set #cm_ax rw.sys 0
execute store result score #cm_ax rw.sys run data get storage railway:conflict_work segment.ax
execute store result storage railway:conflict_work canonical.ax int 1 run scoreboard players get #cm_ax rw.sys
scoreboard players set #cm_ay rw.sys 0
execute store result score #cm_ay rw.sys run data get storage railway:conflict_work segment.ay
execute store result storage railway:conflict_work canonical.ay int 1 run scoreboard players get #cm_ay rw.sys
scoreboard players set #cm_az rw.sys 0
execute store result score #cm_az rw.sys run data get storage railway:conflict_work segment.az
execute store result storage railway:conflict_work canonical.az int 1 run scoreboard players get #cm_az rw.sys
scoreboard players set #cm_ux rw.sys 0
execute store result score #cm_ux rw.sys run data get storage railway:conflict_work segment.ux
execute store result storage railway:conflict_work canonical.ux int 1 run scoreboard players get #cm_ux rw.sys
scoreboard players set #cm_uy rw.sys 0
execute store result score #cm_uy rw.sys run data get storage railway:conflict_work segment.uy
execute store result storage railway:conflict_work canonical.uy int 1 run scoreboard players get #cm_uy rw.sys
scoreboard players set #cm_uz rw.sys 0
execute store result score #cm_uz rw.sys run data get storage railway:conflict_work segment.uz
execute store result storage railway:conflict_work canonical.uz int 1 run scoreboard players get #cm_uz rw.sys
scoreboard players set #cm_length rw.sys 0
execute store result score #cm_length rw.sys run data get storage railway:conflict_work segment.length
execute store result storage railway:conflict_work canonical.length int 1 run scoreboard players get #cm_length rw.sys
execute store result score #cm_tag_ok rw.sys run function railway:internal/conflicts/validate_segment with storage railway:conflict_work canonical
execute unless score #cm_tag_ok rw.sys matches 1 run return 0
execute unless score #cm_ax rw.sys matches -16000000..16000000 run return 0
execute unless score #cm_ay rw.sys matches -16000000..16000000 run return 0
execute unless score #cm_az rw.sys matches -16000000..16000000 run return 0
execute unless score #cm_ux rw.sys matches -1000..1000 run return 0
execute unless score #cm_uy rw.sys matches -1000..1000 run return 0
execute unless score #cm_uz rw.sys matches -1000..1000 run return 0
execute if score #cm_ux rw.sys matches 0 if score #cm_uy rw.sys matches 0 if score #cm_uz rw.sys matches 0 run return 0
execute unless score #cm_length rw.sys matches 1..2000000 run return 0
$scoreboard players set #cm_divisor rw.sys $(tile)
scoreboard players set #cm_10000 rw.sys 10000
scoreboard players operation #cm_divisor rw.sys *= #cm_10000 rw.sys
# Split multiplication avoids length*direction overflow.
scoreboard players operation #cm_delta rw.sys = #cm_length rw.sys
scoreboard players operation #cm_delta rw.sys /= #thousand rw.sys
scoreboard players operation #cm_delta rw.sys *= #cm_ux rw.sys
scoreboard players operation #cm_rem rw.sys = #cm_length rw.sys
scoreboard players operation #cm_rem rw.sys %= #thousand rw.sys
scoreboard players operation #cm_rem rw.sys *= #cm_ux rw.sys
scoreboard players operation #cm_rem rw.sys /= #thousand rw.sys
scoreboard players operation #cm_delta rw.sys += #cm_rem rw.sys
scoreboard players operation #cm_end rw.sys = #cm_ax rw.sys
scoreboard players operation #cm_end rw.sys += #cm_delta rw.sys
execute store result storage railway:conflict_work endpoint.x int 1 run scoreboard players get #cm_end rw.sys
scoreboard players operation #cm_lo rw.sys = #cm_ax rw.sys
scoreboard players operation #cm_hi rw.sys = #cm_end rw.sys
execute if score #cm_end rw.sys < #cm_ax rw.sys run scoreboard players operation #cm_lo rw.sys = #cm_end rw.sys
execute if score #cm_end rw.sys < #cm_ax rw.sys run scoreboard players operation #cm_hi rw.sys = #cm_ax rw.sys
scoreboard players remove #cm_lo rw.sys 8000
scoreboard players add #cm_hi rw.sys 8000
scoreboard players operation #cm_lo rw.sys /= #cm_divisor rw.sys
scoreboard players operation #cm_hi rw.sys /= #cm_divisor rw.sys
execute store result storage railway:conflicts job.box.min_x int 1 run scoreboard players get #cm_lo rw.sys
execute store result storage railway:conflicts job.box.max_x int 1 run scoreboard players get #cm_hi rw.sys
execute store result storage railway:conflicts job.box.x int 1 run scoreboard players get #cm_lo rw.sys
scoreboard players operation #cm_size_x rw.sys = #cm_hi rw.sys
scoreboard players operation #cm_size_x rw.sys -= #cm_lo rw.sys
scoreboard players add #cm_size_x rw.sys 1
execute unless score #cm_size_x rw.sys matches 1..64 run return 0
# Split multiplication avoids length*direction overflow.
scoreboard players operation #cm_delta rw.sys = #cm_length rw.sys
scoreboard players operation #cm_delta rw.sys /= #thousand rw.sys
scoreboard players operation #cm_delta rw.sys *= #cm_uy rw.sys
scoreboard players operation #cm_rem rw.sys = #cm_length rw.sys
scoreboard players operation #cm_rem rw.sys %= #thousand rw.sys
scoreboard players operation #cm_rem rw.sys *= #cm_uy rw.sys
scoreboard players operation #cm_rem rw.sys /= #thousand rw.sys
scoreboard players operation #cm_delta rw.sys += #cm_rem rw.sys
scoreboard players operation #cm_end rw.sys = #cm_ay rw.sys
scoreboard players operation #cm_end rw.sys += #cm_delta rw.sys
execute store result storage railway:conflict_work endpoint.y int 1 run scoreboard players get #cm_end rw.sys
scoreboard players operation #cm_lo rw.sys = #cm_ay rw.sys
scoreboard players operation #cm_hi rw.sys = #cm_end rw.sys
execute if score #cm_end rw.sys < #cm_ay rw.sys run scoreboard players operation #cm_lo rw.sys = #cm_end rw.sys
execute if score #cm_end rw.sys < #cm_ay rw.sys run scoreboard players operation #cm_hi rw.sys = #cm_ay rw.sys
scoreboard players remove #cm_lo rw.sys 8000
scoreboard players add #cm_hi rw.sys 8000
scoreboard players operation #cm_lo rw.sys /= #cm_divisor rw.sys
scoreboard players operation #cm_hi rw.sys /= #cm_divisor rw.sys
execute store result storage railway:conflicts job.box.min_y int 1 run scoreboard players get #cm_lo rw.sys
execute store result storage railway:conflicts job.box.max_y int 1 run scoreboard players get #cm_hi rw.sys
execute store result storage railway:conflicts job.box.y int 1 run scoreboard players get #cm_lo rw.sys
scoreboard players operation #cm_size_y rw.sys = #cm_hi rw.sys
scoreboard players operation #cm_size_y rw.sys -= #cm_lo rw.sys
scoreboard players add #cm_size_y rw.sys 1
execute unless score #cm_size_y rw.sys matches 1..64 run return 0
# Split multiplication avoids length*direction overflow.
scoreboard players operation #cm_delta rw.sys = #cm_length rw.sys
scoreboard players operation #cm_delta rw.sys /= #thousand rw.sys
scoreboard players operation #cm_delta rw.sys *= #cm_uz rw.sys
scoreboard players operation #cm_rem rw.sys = #cm_length rw.sys
scoreboard players operation #cm_rem rw.sys %= #thousand rw.sys
scoreboard players operation #cm_rem rw.sys *= #cm_uz rw.sys
scoreboard players operation #cm_rem rw.sys /= #thousand rw.sys
scoreboard players operation #cm_delta rw.sys += #cm_rem rw.sys
scoreboard players operation #cm_end rw.sys = #cm_az rw.sys
scoreboard players operation #cm_end rw.sys += #cm_delta rw.sys
execute store result storage railway:conflict_work endpoint.z int 1 run scoreboard players get #cm_end rw.sys
scoreboard players operation #cm_lo rw.sys = #cm_az rw.sys
scoreboard players operation #cm_hi rw.sys = #cm_end rw.sys
execute if score #cm_end rw.sys < #cm_az rw.sys run scoreboard players operation #cm_lo rw.sys = #cm_end rw.sys
execute if score #cm_end rw.sys < #cm_az rw.sys run scoreboard players operation #cm_hi rw.sys = #cm_az rw.sys
scoreboard players remove #cm_lo rw.sys 8000
scoreboard players add #cm_hi rw.sys 8000
scoreboard players operation #cm_lo rw.sys /= #cm_divisor rw.sys
scoreboard players operation #cm_hi rw.sys /= #cm_divisor rw.sys
execute store result storage railway:conflicts job.box.min_z int 1 run scoreboard players get #cm_lo rw.sys
execute store result storage railway:conflicts job.box.max_z int 1 run scoreboard players get #cm_hi rw.sys
execute store result storage railway:conflicts job.box.z int 1 run scoreboard players get #cm_lo rw.sys
scoreboard players operation #cm_size_z rw.sys = #cm_hi rw.sys
scoreboard players operation #cm_size_z rw.sys -= #cm_lo rw.sys
scoreboard players add #cm_size_z rw.sys 1
execute unless score #cm_size_z rw.sys matches 1..64 run return 0
scoreboard players operation #cm_volume rw.sys = #cm_size_x rw.sys
scoreboard players operation #cm_volume rw.sys *= #cm_size_y rw.sys
scoreboard players operation #cm_volume rw.sys *= #cm_size_z rw.sys
execute unless score #cm_volume rw.sys matches 1..512 run return 0
return run function railway:internal/conflicts/join with storage railway:conflict_work canonical
