func signalExecute(_ work: () throws -> Void) throws { try work() }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
