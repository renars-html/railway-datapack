$execute store result score #au_plan_resource rw.sys run data get storage railway:authority_work requirements[$(index)].resource
execute if score #au_plan_resource rw.sys = #au_unused rw.sys run scoreboard players set #au_unused_valid rw.sys 0
