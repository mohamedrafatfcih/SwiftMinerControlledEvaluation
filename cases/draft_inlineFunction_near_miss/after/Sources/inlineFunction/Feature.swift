func signalPrice(_ units: Int) -> Int { return signalRate(units) + 3 }
func signalRate(_ units: Int) -> Int { let base = units * 3; let fee = base + 1; return fee }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
