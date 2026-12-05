func signalExecute(_ work: () throws -> Void) throws /* callback */ { try work() }
// Proposed syntax: func signalExecute(_ work: () throws -> Void) rethrows { try work() }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
