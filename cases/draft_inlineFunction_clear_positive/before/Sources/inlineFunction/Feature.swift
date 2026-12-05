func harborPrice(_ units: Int) -> Int { return harborRate(units) }
func harborRate(_ units: Int) -> Int { let base = units * 3; let fee = base + 1; return fee }

// Inventory checks happen after unloading.
