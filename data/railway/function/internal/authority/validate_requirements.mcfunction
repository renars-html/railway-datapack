execute if score #au_i rw.sys >= #au_count rw.sys run return 1
execute store result storage railway:authority_work check.index int 1 run scoreboard players get #au_i rw.sys
function railway:internal/authority/read_requirement with storage railway:authority_work check
scoreboard players add #au_i rw.sys 1
return run function railway:internal/authority/validate_requirements
