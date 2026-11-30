data modify storage railway:api result set value {ok:0b,error:"Network ID limit reached."}
data modify storage railway:authority_work create set value {kind:"runtime",task:0}
return run function railway:internal/authority/create with storage railway:authority_work create
