$execute unless data storage railway:physical_work raw{network:$(network),path:$(path),first_plan:$(first_plan),count:$(count)} run return 0
$data modify storage railway:authority_work ctx set value {network:$(network)}
execute store result score #pl_ok rw.sys run function railway:internal/authority/access with storage railway:authority_work ctx
execute unless score #pl_ok rw.sys matches 1 run return 0
$execute unless data storage railway:authority networks.n$(network){state:"draft"} run return 0
$execute if data storage railway:authority networks.n$(network).layout run return 0
$execute if data storage railway:authority networks.n$(network).conflicts run data modify storage railway:api result set value {ok:0b,error:"Spatial-cell authority requires its own movement-layout compiler; compile_loop supports uniform progress sections."}
$execute if data storage railway:authority networks.n$(network).conflicts run return 0
$execute store result score #pl_net_profile rw.sys run data get storage railway:authority networks.n$(network).profile
execute unless score #pl_net_profile rw.sys = #base_profile rw.sys run return 0
$execute unless data storage railway:geometry paths.p$(path){state:"ready"} run return 0
execute store result score #pl_path_ok rw.sys run function railway:internal/physical/simple_path with storage railway:physical_work ctx
execute unless score #pl_path_ok rw.sys matches 1 run return 0
$execute store result score #pl_profile rw.sys run data get storage railway:geometry paths.p$(path).metadata.profile
execute unless score #pl_profile rw.sys = #base_profile rw.sys run return 0
$execute store result score #pl_length rw.sys run data get storage railway:geometry paths.p$(path).metadata.fine_length
$execute store result score #pl_factor rw.sys run data get storage railway:geometry paths.p$(path).metadata.speed_factor
execute unless score #pl_length rw.sys matches 80000..8192000 run return 0
scoreboard players set #pl_n rw.sys 0
execute store result score #pl_n rw.sys run data get storage railway:physical_work raw.resources
execute unless score #pl_n rw.sys matches 8 run return 0
scoreboard players set #pl_speed rw.sys 0
execute store result score #pl_speed rw.sys run data get storage railway:physical_work raw.speed 1000
execute unless score #pl_speed rw.sys matches 50..20000 run return 0
scoreboard players operation #pl_speed rw.sys *= #thousand rw.sys
scoreboard players operation #pl_speed rw.sys /= #pl_factor rw.sys
scoreboard players set #pl_brake rw.sys 0
execute store result score #pl_brake rw.sys run data get storage railway:physical_work raw.decel 1000
execute unless score #pl_brake rw.sys matches 2000..5000 run return 0
scoreboard players add #pl_brake rw.sys 250
scoreboard players operation #pl_brake rw.sys /= #fivehundred rw.sys
scoreboard players operation #pl_brake rw.sys *= #fivehundred rw.sys
scoreboard players operation #pl_brake rw.sys /= #fifty rw.sys
$scoreboard players set #pl_span rw.sys $(count)
scoreboard players remove #pl_span rw.sys 1
scoreboard players operation #pl_span rw.sys *= #offset rw.dev
scoreboard players operation #pl_span rw.sys *= #thousand rw.sys
scoreboard players add #pl_span rw.sys 16000
execute if score #pl_span rw.sys >= #pl_length rw.sys run return 0
scoreboard players remove #pl_span rw.sys 8000
scoreboard players operation #pl_min rw.sys = #pl_length rw.sys
scoreboard players operation #pl_min rw.sys /= #eight rw.sys
scoreboard players operation #pl_rear rw.sys = #pl_span rw.sys
scoreboard players operation #pl_rear rw.sys += #pl_min rw.sys
scoreboard players remove #pl_rear rw.sys 1
scoreboard players operation #pl_rear rw.sys /= #pl_min rw.sys
# Discrete full-speed braking distance, plus one movement tick and the front margin.
scoreboard players operation #pl_k rw.sys = #pl_speed rw.sys
scoreboard players remove #pl_k rw.sys 1
scoreboard players operation #pl_k rw.sys /= #pl_brake rw.sys
scoreboard players operation #pl_stop rw.sys = #pl_k rw.sys
scoreboard players operation #pl_stop rw.sys *= #pl_speed rw.sys
scoreboard players operation #pl_term rw.sys = #pl_k rw.sys
scoreboard players add #pl_term rw.sys 1
scoreboard players operation #pl_term rw.sys *= #pl_k rw.sys
scoreboard players operation #pl_term rw.sys /= #two rw.sys
scoreboard players operation #pl_term rw.sys *= #pl_brake rw.sys
scoreboard players operation #pl_stop rw.sys -= #pl_term rw.sys
scoreboard players operation #pl_stop rw.sys += #pl_speed rw.sys
scoreboard players add #pl_stop rw.sys 8000
scoreboard players operation #pl_forward rw.sys = #pl_stop rw.sys
scoreboard players operation #pl_forward rw.sys += #pl_min rw.sys
scoreboard players remove #pl_forward rw.sys 1
scoreboard players operation #pl_forward rw.sys /= #pl_min rw.sys
scoreboard players operation #pl_window rw.sys = #pl_rear rw.sys
scoreboard players operation #pl_window rw.sys += #pl_forward rw.sys
scoreboard players add #pl_window rw.sys 1
execute if score #pl_window rw.sys matches 9.. run scoreboard players set #pl_window rw.sys 8
$data modify storage railway:physical_work draft set value {layout:{version:2,margin:8000,path:$(path),count_cap:$(count),first_plan:$(first_plan),intervals:[]},plans:{}}
execute store result storage railway:physical_work draft.layout.offset int 1 run scoreboard players get #offset rw.dev
execute store result storage railway:physical_work draft.layout.profile int 1 run scoreboard players get #pl_profile rw.sys
execute store result storage railway:physical_work draft.layout.length int 1 run scoreboard players get #pl_length rw.sys
execute store result storage railway:physical_work draft.layout.cruise_cap int 1 run scoreboard players get #pl_speed rw.sys
execute store result storage railway:physical_work draft.layout.brake_min int 1 run scoreboard players get #pl_brake rw.sys
execute store result storage railway:physical_work draft.layout.rear_blocks int 1 run scoreboard players get #pl_rear rw.sys
execute store result storage railway:physical_work draft.layout.forward_blocks int 1 run scoreboard players get #pl_forward rw.sys
execute store result storage railway:physical_work draft.layout.window_size int 1 run scoreboard players get #pl_window rw.sys
data modify storage railway:physical_work draft.layout.resources set from storage railway:physical_work raw.resources
data modify storage railway:physical_work seen set value {}
scoreboard players set #pl_i rw.sys 0
scoreboard players set #pl_ok rw.sys 1
function railway:internal/physical/validate_resources
execute unless score #pl_ok rw.sys matches 1 run return 0
scoreboard players set #pl_i rw.sys 0
function railway:internal/physical/build_intervals
scoreboard players set #pl_i rw.sys 0
function railway:internal/physical/build_windows
scoreboard players set #pl_i rw.sys 0
function railway:internal/physical/build_rolling
# All validation/compilation completes before any definitions are published.
scoreboard players set #pl_i rw.sys 0
function railway:internal/physical/publish
$data modify storage railway:authority networks.n$(network).layout set from storage railway:physical_work draft.layout
data modify storage railway:api result set value {ok:1b}
return 1
