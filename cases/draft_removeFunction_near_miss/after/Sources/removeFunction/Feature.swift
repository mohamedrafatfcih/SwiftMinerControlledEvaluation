struct SignalShelf { let signalIdentifier: Int }
func signalRotate(_ angle: Int) -> Int { angle % 360 } // retained
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
