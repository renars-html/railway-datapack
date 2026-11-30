$execute unless data storage railway:physical_work item{resource:$(resource)} run scoreboard players set #pl_ok rw.sys 0
$execute unless data storage railway:authority networks.n$(network).resources.r$(resource){junction:0} run scoreboard players set #pl_ok rw.sys 0
$execute if data storage railway:authority networks.n$(network).plans.p$(plan) run scoreboard players set #pl_ok rw.sys 0
$execute if data storage railway:physical_work seen.r$(resource) run scoreboard players set #pl_ok rw.sys 0
$data modify storage railway:physical_work seen.r$(resource) set value 1b
