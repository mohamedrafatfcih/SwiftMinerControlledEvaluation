func signalWork(signalAccept: (Int) -> Void, signalReject: (Int) -> Void) { signalAccept(5) }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
