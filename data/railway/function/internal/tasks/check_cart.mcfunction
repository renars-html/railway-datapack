execute unless score @s rw.validtick = #tick rw.sys run scoreboard players set #test_bad_cart rw.sys 1
execute store result storage railway:task_work ctx.car int 1 run scoreboard players get @s rw.car
function railway:internal/tasks/check_cargo with storage railway:task_work ctx
function railway:internal/movement/cart_target
function railway:internal/tasks/check_position with storage railway:motion target
