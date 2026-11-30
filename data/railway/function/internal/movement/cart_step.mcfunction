# Reuse this tick's authoritative membership verification.
execute unless score @s rw.validtick = #tick rw.sys run return 0
function railway:internal/movement/cart_target
function railway:dev/internal/apply with storage railway:motion target
