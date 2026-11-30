execute if score #au_i rw.sys >= #au_count rw.sys run return 1
execute store result storage railway:authority_work scan.index int 1 run scoreboard players get #au_i rw.sys
function railway:internal/authority/read_scan with storage railway:authority_work scan
function railway:internal/authority/check_extension_setting with storage railway:authority_work item
scoreboard players add #au_i rw.sys 1
return run function railway:internal/authority/check_extension_settings
