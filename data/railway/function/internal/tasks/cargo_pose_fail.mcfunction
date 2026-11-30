$data modify storage railway:tasks tasks.t$(task).report.error set value "Cargo changed or a cart is outside its expected server position."
$data modify storage railway:tasks tasks.t$(task).report.state set value "failed"
