execute store result score #cm_profile rw.sys run data get storage railway:conflicts job.profile
execute unless score #cm_profile rw.sys = #base_profile rw.sys run return run function railway:internal/conflicts/fail_profile with storage railway:conflicts active_job
execute if data storage railway:conflicts job{stage:"path"} run return run function railway:internal/conflicts/path with storage railway:conflicts job
execute if data storage railway:conflicts job{stage:"edge"} run return run function railway:internal/conflicts/edge with storage railway:conflicts job
execute if data storage railway:conflicts job{stage:"segment"} run return run function railway:internal/conflicts/segment with storage railway:conflicts job
execute if data storage railway:conflicts job{stage:"cells"} run return run function railway:internal/conflicts/cell with storage railway:conflicts job
