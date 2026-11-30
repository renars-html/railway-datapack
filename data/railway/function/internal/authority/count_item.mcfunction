$execute if data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(train)} run scoreboard players add #au_owned rw.sys 1
$execute if data storage railway:authority networks.n$(network).resources.r$(resource){owner:$(train),occupied:1} run scoreboard players add #au_occupied rw.sys 1
