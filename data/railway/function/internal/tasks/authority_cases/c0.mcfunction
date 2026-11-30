scoreboard players set #at_entered rw.sys 1
scoreboard players set #at_valid rw.sys 1
$data modify storage railway:authority_test input set value {network:$(network),train:2147483646}
execute store result score #at_result rw.sys run function railway:api/authority/register with storage railway:authority_test input
execute unless score #at_result rw.sys matches 0 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),resource:1,junction:0}
execute store result score #at_result rw.sys run function railway:api/authority/add_resource with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),resource:2,junction:1}
execute store result score #at_result rw.sys run function railway:api/authority/add_resource with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),resource:3,junction:0}
execute store result score #at_result rw.sys run function railway:api/authority/add_resource with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),resource:4,junction:0}
execute store result score #at_result rw.sys run function railway:api/authority/add_resource with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),plan:4,requirements:[{resource:1,setting:-1},{resource:1,setting:-1}]}
execute store result score #at_result rw.sys run function railway:api/authority/add_plan with storage railway:authority_test input
execute unless score #at_result rw.sys matches 0 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),plan:1,requirements:[{resource:1,setting:-1},{resource:2,setting:0},{resource:3,setting:-1}]}
execute store result score #at_result rw.sys run function railway:api/authority/add_plan with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),plan:2,requirements:[{resource:3,setting:-1},{resource:2,setting:1},{resource:1,setting:-1}]}
execute store result score #at_result rw.sys run function railway:api/authority/add_plan with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),plan:3,requirements:[{resource:4,setting:-1}]}
execute store result score #at_result rw.sys run function railway:api/authority/add_plan with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),resource:5,junction:0}
execute store result score #at_result rw.sys run function railway:api/authority/add_resource with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),resource:6,junction:1}
execute store result score #at_result rw.sys run function railway:api/authority/add_resource with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),resource:7,junction:0}
execute store result score #at_result rw.sys run function railway:api/authority/add_resource with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),plan:4,requirements:[{resource:3,setting:-1},{resource:4,setting:-1}]}
execute store result score #at_result rw.sys run function railway:api/authority/add_plan with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),plan:5,requirements:[{resource:2,setting:1},{resource:4,setting:-1}]}
execute store result score #at_result rw.sys run function railway:api/authority/add_plan with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),plan:6,requirements:[{resource:4,setting:-1},{resource:5,setting:-1}]}
execute store result score #at_result rw.sys run function railway:api/authority/add_plan with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),plan:7,requirements:[{resource:4,setting:-1},{resource:6,setting:0},{resource:7,setting:-1}]}
execute store result score #at_result rw.sys run function railway:api/authority/add_plan with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),plan:8,requirements:[{resource:6,setting:1},{resource:7,setting:-1}]}
execute store result score #at_result rw.sys run function railway:api/authority/add_plan with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network)}
execute store result score #at_result rw.sys run function railway:api/authority/seal with storage railway:authority_test input
execute unless score #at_result rw.sys matches 1 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_test input set value {network:$(network),resource:5,junction:0}
execute store result score #at_result rw.sys run function railway:api/authority/add_resource with storage railway:authority_test input
execute unless score #at_result rw.sys matches 0 run scoreboard players set #at_valid rw.sys 0
$data modify storage railway:authority_work ctx set value {network:$(network),train:1}
function railway:internal/authority/register_client with storage railway:authority_work ctx
$data modify storage railway:authority_work ctx set value {network:$(network),train:2}
function railway:internal/authority/register_client with storage railway:authority_work ctx
$data modify storage railway:authority_work ctx set value {network:$(network),train:3}
function railway:internal/authority/register_client with storage railway:authority_work ctx

$execute if score #at_valid rw.sys matches 1 run data modify storage railway:tasks tasks.t$(task).report.checks append value "immutable_shared_conflict_plans"
execute unless score #at_valid rw.sys matches 1 run function railway:internal/tasks/authority_fail with storage railway:task_work ctx
function railway:internal/tasks/authority_next with storage railway:authority_test ctx
