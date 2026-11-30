$execute if data storage railway:conflicts maps.m$(map).error run data modify storage railway:tasks tasks.t$(task).report.compile_error set from storage railway:conflicts maps.m$(map).error
$execute if data storage railway:conflicts maps.m$(map).failure run data modify storage railway:tasks tasks.t$(task).report.compile_failure set from storage railway:conflicts maps.m$(map).failure
