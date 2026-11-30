$data modify storage railway:traffic paths.p$(geometry).blocks.b$(block) set value {owner:0,external:0,external_owner:0}
$execute store result storage railway:traffic paths.p$(geometry).blocks.b$(block).start int 1 run scoreboard players get #tr_start rw.sys
$execute store result storage railway:traffic paths.p$(geometry).blocks.b$(block).end int 1 run scoreboard players get #tr_end rw.sys
