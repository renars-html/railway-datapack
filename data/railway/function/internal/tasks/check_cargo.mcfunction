data modify storage railway:task_work actual_items set value []
data modify storage railway:task_work actual_items set from entity @s Items
$data modify storage railway:task_work expected_items set from storage railway:tasks tasks.t$(task).cargo.c$(car)
execute store success score #test_changed rw.sys run data modify storage railway:task_work expected_items set from storage railway:task_work actual_items
execute if score #test_changed rw.sys matches 1 run scoreboard players set #test_bad_cart rw.sys 1
