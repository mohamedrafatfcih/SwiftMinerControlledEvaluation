func harborCost(_ seats: Int) -> Int { return harborFee(seats) }
func harborFee(_ seats: Int) -> Int { let doubled = seats * 2; let fee = doubled + 9; return fee }

// Inventory checks happen after unloading.
