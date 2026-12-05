func signalWork(signalAccept: (Int) -> Void, signalReject: (Int) -> Void) { signalAccept(3) }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
