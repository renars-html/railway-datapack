$execute store result score #pa_desired rw.sys run data get storage railway:authority networks.n$(network).layout.intervals[$(index)].plan
$execute if data storage railway:authority networks.n$(network).layout.intervals[$(index)].rolling_plan store result score #pa_desired rw.sys run data get storage railway:authority networks.n$(network).layout.intervals[$(index)].rolling_plan
