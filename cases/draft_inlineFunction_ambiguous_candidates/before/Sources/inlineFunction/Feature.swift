func primaryPrice(_ units: Int) -> Int { return primaryRate(units) }
func primaryRate(_ units: Int) -> Int { let base = units * 3; let fee = base + 1; return fee }

func alternatePrice(_ units: Int) -> Int { return alternateRate(units) }
func alternateRate(_ units: Int) -> Int { let base = units * 3; let fee = base + 1; return fee }

// Inventory checks happen after unloading.
