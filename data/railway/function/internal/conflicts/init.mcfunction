execute unless data storage railway:conflicts next_id run data modify storage railway:conflicts next_id set value 0
execute unless data storage railway:conflicts maps run data modify storage railway:conflicts maps set value {}
execute unless data storage railway:conflicts cache run data modify storage railway:conflicts cache set value {}
data modify storage railway:state conflicts_schema set value 1
