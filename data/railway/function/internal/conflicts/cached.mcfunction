$data modify storage railway:conflict_work answer.id set from storage railway:conflicts cache.p$(first)_p$(second)_t$(tile)
return run function railway:internal/conflicts/ready_result with storage railway:conflict_work answer
