enum SignalArrival { case scheduled; case delayed(minutes: Int) }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
