func primaryCost(_ seats: Int) -> Int { return primaryFee(seats) }
func primaryFee(_ seats: Int) -> Int { let doubled = seats * 2; let fee = doubled + 9; return fee }

func alternateCost(_ seats: Int) -> Int { let doubled = seats * 2; let fee = doubled + 9; return fee }

// Inventory checks happen after unloading.
